import 'dart:io';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/db_model/employee_db_function_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/db_functions/employee_db_functions.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/employee_home_screen_api.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'mark_attendance_event.dart';

part 'mark_attendance_state.dart';

class MarkAttendanceBloc
    extends Bloc<MarkAttendanceEvent, MarkAttendanceState> {
  MarkAttendanceBloc() : super(MarkAttendanceInitial()) {
    on<SubmitAttendanceEvent>((event, emit) async {
      emit(MarkAttendanceLoading());

      // if (event.isGpsAttendance) {
        final connectivity = await _isInternetAvailable();

        final prefs = await SharedPreferences.getInstance();
        final isServerLive = prefs.getBool('isserverlive') ?? true;

        if (!connectivity || !isServerLive) {
          // Handle offline attendance
          String remark = event.remark;

          final obj = EmployeeDbFunctionModel(
            latitude: event.latitude,
            longitude: event.longitude,
            address: cleanAddress(event.address),
            remark2: event.remark2,
            date: event.dateTime,
            remark: remark,
            photo: event.selectedImage,
          );

          try {
            // Make sure this function is awaited in case it's async
            await EmployeeDbFunctions.instance.addLocation(obj);
            final shared = await SharedPreferences.getInstance();
            final attendanceMode = shared.getString("AttendanceMode");
            isSendFinished = true;
            emit(MarkAttendanceSuccess(
              "Location Successfully Stored locally.\n Connection to the server could not be made"
              "Address: ${cleanAddress(event.address)}",
              address: cleanAddress(event.address),
              latitude: event.latitude,
              longitude: event.longitude,
              remark: remark,
              attendanceMode: attendanceMode
            ));
          } catch (e) {
            isSendFinished = true;
            emit(MarkAttendanceFailure("Error while adding to local DB: $e"));
          }

          return; // Exit early since this was offline flow
        }
      // }

      // Online flow--------->
      try {
        final response = await EmployeeHomeScreenApi.markGPSAttendance(
          latitude: event.latitude,
          longitude: event.longitude,
          userName: AppConstants.employeeCode.toString(),
          address: cleanAddress(event.address),
          dateTime: event.dateTime,
          remark2: event.remark2,
          remark: event.remark,
          selectedImage: event.selectedImage,
        );
        final shared = await SharedPreferences.getInstance();
        final attendanceMode = shared.getString("AttendanceMode");
        isSendFinished = true;

        if (response.success){
          emit(MarkAttendanceSuccess(
            "${response.address}",
            address: cleanAddress(event.address),
            latitude: event.latitude,
            longitude: event.longitude,
            remark: event.remark,
            attendanceMode: attendanceMode
          ));
        } else{
          
        }
        

        if (!connectivity || !isServerLive) {
          add(UploadPendingAttendanceEvent());
        }

        print("--------${response}");
      } catch (e) {
        isSendFinished = true;
        emit(MarkAttendanceFailure("Error marking attendance: $e"));
      }
    });

    on<UploadPendingAttendanceEvent>(
      (event, emit) async {
        
        bool hasInternet = await InternetConnectionChecker().hasConnection;

        if (hasInternet) {
        } else {
          return;
        }

      final result = await EmployeeDbFunctions.instance.getAllLocation();

      if (result.isEmpty) {
        return;
      }

      for (int i = 0; i < result.length; i++) {
        try {
          // Update missing/invalid address
          if (result[i].address == "Can't fetch location address" ||
              result[i].address == "Unknown Address") {
            final address = await _fetchAddress(
                result[i].latitude, result[i].longitude);

            if (address == "Unknown Address") {
              // Skip this record, try next one later
              continue;
             }
            result[i].address = address;
          }

          // Call API and capture response
          final response = await EmployeeHomeScreenApi.markGPSAttendance(
            latitude: result[i].latitude,
            longitude: result[i].longitude,
            userName: AppConstants.employeeCode.toString(),
            address: cleanAddress(result[i].address),
            dateTime: result[i].date,
            remark2: result[i].remark2,
            remark: result[i].remark,
            selectedImage: result[i].photo,
          );

          // Delete only on success
          if (response.success) {
            await EmployeeDbFunctions.instance.deletePending(result[i].date);
          } else {
            // Server ne reject kiya, local record ko rakho
            print("Upload failed or rejected for ${result[i].date}: $response");
           }
        } catch (e) {
          // Agar koi error aayi to skip karo, baki records process honge
          print("Error uploading record ${result[i].date}: $e");
          continue;
         }
      }

      await Future.delayed(const Duration(milliseconds: 100));
    });
  }

  Future<bool> _isInternetAvailable() async {
    try {
      final connectivity = await InternetAddress.lookup('google.com');
      // //print("connectivity=$connectivity");
      return connectivity.isNotEmpty && connectivity[0].rawAddress.isNotEmpty
          ? true
          : false;
    } catch (e) {
      return false;
    }
  }

  List<dynamic> pendingAttendance = [];
  bool isSendFinished = true;

  Future<String> _fetchAddress(String? _latitude, String? _longitude) async {
    if (_latitude != null &&
        _longitude != null &&
        _latitude != "Fetching latitude..." &&
        _longitude != "Fetching longitude...") {
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
            double.parse(_latitude), double.parse(_longitude));
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];

          // Building a complete address
          String address = '';

          if (place.name != null && place.name!.isNotEmpty) {
            address += '${place.name}, ';
          }

          if (place.thoroughfare != null && place.thoroughfare!.isNotEmpty) {
            address = place.thoroughfare!;
            if (place.subThoroughfare != null &&
                place.subThoroughfare!.isNotEmpty) {
              address += ' ${place.subThoroughfare!}';
            }
            address += ', ';
          }

          if (place.subLocality != null && place.subLocality!.isNotEmpty) {
            address += '${place.subLocality}, ';
          }
          if (place.locality != null && place.locality!.isNotEmpty) {
            address += '${place.locality}, ';
          }

          if (place.subAdministrativeArea != null &&
              place.subAdministrativeArea!.isNotEmpty) {
            address += '${place.subAdministrativeArea}, ';
          }
          if (place.administrativeArea != null &&
              place.administrativeArea!.isNotEmpty) {
            address += '${place.administrativeArea}, ';
          }

          if (place.postalCode != null && place.postalCode!.isNotEmpty) {
            address += '${place.postalCode}, ';
          }

          if (place.country != null && place.country!.isNotEmpty) {
            address += place.country.toString();
          }

          // Remove any trailing comma and space
          // print("address =$address");
          return address.replaceAll(RegExp(r', $'), '');
        } else {
          return 'Unknown Address';
        }
      } on PlatformException catch (e) {
        e;
        // print("errror=${e.details}  ");
        // print("errror=${e.code}  ");
        // print("errror=${e.message}  ");
        // print("errror=${e.stacktrace}  ");
        return "Unknown Address";
      }
    } else {
      print("lat=$_latitude , long=$_longitude , ");
      return "Unknown Address";
    }
  }

  String cleanAddress(String address) {
    String sanitized = address.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), ' ');
    return sanitized.replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}
