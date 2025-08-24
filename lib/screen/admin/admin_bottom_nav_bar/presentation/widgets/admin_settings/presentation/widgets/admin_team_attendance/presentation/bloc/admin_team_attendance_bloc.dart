import 'dart:convert';

import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/data/repository/admin_team_attendance_api.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/employee_home_screen_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';

part 'admin_team_attendance_event.dart';
part 'admin_team_attendance_state.dart';

class AdminTeamAttendanceBloc
    extends Bloc<AdminTeamAttendanceEvent, AdminTeamAttendanceState> {
  AdminTeamAttendanceBloc() : super(AdminTeamAttendanceInitialState()) {
    on<AdminTeamAttendanceGetAllEmployeeEvent>((event, emit) async {
      cameraEnabling(event.ctx);
      emit(AdminTeamAttendanceGettingAllEmployeeState());
      searchController.clear();
      final result = await AdminTeamAttendanceApi.getAllEmployee();
      if (result.runtimeType == String) {
        emit(AdminTeamAttendanceGotAllEmployeeErrorState(msg: result));
      } else {
        tempEmployeeList.clear();
        employeeList = result;
        tempEmployeeList.addAll(result);
        emit(AdminTeamAttendanceGotAllEmployeeSuccessState());
      }
    });
    on<AdminTeamAttendanceSearchEvent>(
      (event, emit) {
        search();
        emit(AdminTeamAttendanceSearchState());
      },
    );
    on<AdminTeamAttendanceRemarkClickedEvent>(
      (event, emit) async {
        await cameraEnabling(event.ctx);
        if (!isCameraEnabled) return;
        if (remarkController.text.trim().isNotEmpty) {
          emit(AdminTeamAttendanceGettingLocationState());
          final result = await getCurrentLocation();
          if (result != "Success") {
            emit(AdminTeamAttendanceRemarkClickedErrorState(msg: result));
          } else {
            emit(AdminTeamAttendanceGotLocationState());
            await pickImage();
            if (imageInBase64 == "") {
              emit(AdminTeamAttendanceRemarkClickedErrorState(
                  msg: "Please select An Image"));
            } else {
              emit(AdminTeamAttendanceGettingLocationState());
              try {
                final result = await EmployeeHomeScreenApi.markGPSAttendance(
                    latitude: latitude.toString(),
                    longitude: longitude.toString(),
                    userName: event.empCode,
                    address: address.toString(),
                    remark2: "4",
                    dateTime: DateFormat('yyyy-MM-dd HH:mm:ss')
                        .format(DateTime.now()),
                    remark: remarkController.text.trim(),
                    selectedImage: imageInBase64);
                clearAll(true);

                emit(AdminTeamAttendanceAttendanceMarkedState(
                    msg: "Attendance marked From $result"));
              } catch (e) {
                emit(AdminTeamAttendanceRemarkClickedErrorState(
                    msg: "Error marking attendance: $e"));
              }
            }
          }
        } else {
          emit(AdminTeamAttendanceRemarkClickedErrorState(
              msg: "Please enter the remark"));
        }
      },
    );
    on<AdminTeamAttendanceRemarkClickedDemoEvent>((event, emit) {
      clearAll(false);
      emit(AdminTeamAttendanceInitialState());
    });
  }
  List<dynamic> employeeList = [];
  List<dynamic> tempEmployeeList = [];
  String imageInBase64 = "";
  String? latitude;
  String? longitude;
  String? address;
  bool isCameraEnabled = false;
  final TextEditingController searchController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();

  ////////// functions /////
  void search() {
    employeeList.clear();
    final query = searchController.text.toLowerCase().trim();

    for (int i = 0; i < tempEmployeeList.length; i++) {
      final name = tempEmployeeList[i]["EmpName"].toString().toLowerCase();
      final code = tempEmployeeList[i]["EmpCode"].toString().toLowerCase();

      if (name.contains(query) || code.contains(query)) {
        employeeList.add(tempEmployeeList[i]);
      }
    }
  }


  Future<String> convertImageToBase64(XFile imageFile) async {
    final originalBytes = await imageFile.readAsBytes();

    final compressedBytes = await FlutterImageCompress.compressWithList(
      originalBytes,
      quality: 50,
      minWidth: 500,
      minHeight: 500,
    );

    return base64Encode(compressedBytes);
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      // Compress the image before uploading
      imageInBase64 = await convertImageToBase64(pickedFile);
      // isImageSelected = true;
    }
  }

  Future<String> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return "Please enable location services.";
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        return "Location permission denied.";
      }
    }

    Position position = await Geolocator.getCurrentPosition(
        forceAndroidLocationManager: true,
        desiredAccuracy: LocationAccuracy.high);

    latitude = position.latitude.toString();
    longitude = position.longitude.toString();

    ////print('Current Latitude: $latitude, Longitude: $longitude');

    final result = await _fetchAddress();
    return result == "Success" ? "Success" : result;
  }

  Future<String> _fetchAddress() async {
    if (latitude != null && longitude != null) {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          double.parse(latitude!), double.parse(longitude!));
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        // Building a complete address
        String _address = '';

        if (place.name != null && place.name!.isNotEmpty) {
          _address += '${place.name}, ';
        }

        if (place.thoroughfare != null && place.thoroughfare!.isNotEmpty) {
          _address += place.thoroughfare!;
          if (place.subThoroughfare != null &&
              place.subThoroughfare!.isNotEmpty) {
            _address += ' ${place.subThoroughfare!}';
          }
          _address += ', ';
        }

        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          _address += '${place.subLocality}, ';
        }
        if (place.locality != null && place.locality!.isNotEmpty) {
          _address += '${place.locality}, ';
        }

        if (place.subAdministrativeArea != null &&
            place.subAdministrativeArea!.isNotEmpty) {
          _address += '${place.subAdministrativeArea}, ';
        }
        if (place.administrativeArea != null &&
            place.administrativeArea!.isNotEmpty) {
          _address += '${place.administrativeArea}, ';
        }

        if (place.postalCode != null && place.postalCode!.isNotEmpty) {
          _address += '${place.postalCode}, ';
        }

        if (place.country != null && place.country!.isNotEmpty) {
          _address += place.country.toString();
        }

        // Remove any trailing comma and space
        address = _address.replaceAll(RegExp(r', $'), '');
      } else {
        address = 'Unknown Address';
      }
      return "Success";
    } else {
      return " Something went wrong while parsing";
    }
  }

  clearAll(bool isDone) {
    latitude = null;
    longitude = null;
    address = null;
    imageInBase64 = "";
    remarkController.clear();
    if (isDone) {
      employeeList.clear();
      employeeList.addAll(tempEmployeeList);
      searchController.clear();
    }
  }

  Future<void> cameraEnabling(BuildContext context) async {
    final cameraPermission = await Permission.camera.status;
    //print(cameraPermission);
    if (cameraPermission == PermissionStatus.permanentlyDenied) {
      // AppConstants.customSnackBar(
      //     ctx: context,
      //     msg:
      //         "Camera permission permanently denied. Please enable from Settings.",
      //     isSuccess: false);

      customDialog(context);
      return;
    } else {
      if (cameraPermission == PermissionStatus.denied) {
        final status = await Permission.camera.request();
        //print("result=$status");
        if (status.isDenied || status.isPermanentlyDenied) {
          // AppConstants.customSnackBar(
          //     ctx: context,
          //     msg: "Please Enable Camera Permission From Setting",
          //     isSuccess: false);
          customDialog(context);
          return;
        }
      }
    }
    isCameraEnabled = true;
  }

  customDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("Please Enable Camera To Mark Attendnace"),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                AppConstants.customSnackBar(
                    ctx: context,
                    msg:
                        "Camera permission denied. Please enable it from Settings.",
                    isSuccess: false);
              },
              child: const Text("No")),
          TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await Geolocator.openAppSettings();
              },
              child: const Text("Open Settings")),
        ],
      ),
    );
  }
}
