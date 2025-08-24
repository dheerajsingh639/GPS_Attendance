import 'dart:math';
import 'dart:developer' as dev;

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/data/model/admin_gps_report_api_modal.dart';
// import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/data/model/admin_gps_report_modal.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/data/repository/admin_gps_report_api.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_polyline/google_maps_polyline.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminGpsReportBloc
    extends Bloc<AdminGpsReportEvent, AdminGpsReportState> {
  AdminGpsReportBloc() : super(AdminGpsReportInitialState()) {
    on<AdminGpsReportDateSelectedEvent>(
      (event, emit) {
        tempDate = event.date;
        employeeSelectedGpsDate = tempDate!;
        selectedDate =
            DateFormat("d - MMMM - y ").format(employeeSelectedGpsDate!);
        emit(AdminGpsReportDateSelectedState());
        selectedDateController.text = selectedDate.toString();
      },
    );
    on<GetAdminGpsReportEvent>(
      (event, emit) async {
        tempList.clear();
        reportList.clear();
        searchController.clear();
        emit(LoadingAdminGpsReportState());

        final obj = AdminGpsReportApiModal(
          coorperateId: AppConstants.employeeLoginName!,
          userName: AppConstants.employeeCode!,
          date: employeeSelectedGpsDate.toString().substring(0, 11),
          // empCode: selectedPrevoiusEmployeeCode == 0
          //     ? "All Employee"
          //     : selectedEmployeeCode.toString()
        );
        searchDropDownController.clear();
        // selectedEmployeeCode = -1;
        tempDate = null;
        selectedDateController.clear();
        try {
          reportList = await AdminGpsReportApi.getGpsReport(obj);
          tempList.addAll(reportList);
          emit(GotAdminGpsReportState());
        } catch (e) {
          emit(GotAdminGpsReportErrorState(
              msg: "Error while getting GPS report"));
        }
      },
    );
    on<AdminGpsReportSearchEvent>(
      (event, emit) {
        searchEmployee();
        emit(AdminGpsReportSearchState());
      },
    );
    on<AdminGpsReportDayDecrementEvent>(
      (event, emit) {
        employeeSelectedGpsDate =
            employeeSelectedGpsDate!.subtract(const Duration(days: 1));
        selectedDate =
            DateFormat("d - MMMM - y ").format(employeeSelectedGpsDate!);

        emit(AdminGpsReportDayChangedState());
        add(GetAdminGpsReportEvent());
      },
    );
    on<AdminGpsReportDayIncrementEvent>(
      (event, emit) {
        employeeSelectedGpsDate =
            employeeSelectedGpsDate!.add(const Duration(days: 1));
        selectedDate =
            DateFormat("d - MMMM - y ").format(employeeSelectedGpsDate!);
        emit(AdminGpsReportDayChangedState());
        add(GetAdminGpsReportEvent());
      },
    );
    on<AdminGpsReportCreateMapEvent>(
      (event, emit) async {
        userImage = event.image;
        employeeRoutes = [];
        polyline = [];
        markersList = [];
        distance = [];
        totalDistance = 0;
        totalTime = "0";
        isPolylineCreated = false;
        onMapCreated(mapController);
        emit(AdminGpsReportCreateMapState());

        final result = await AdminGpsReportApi.getRoute(AdminGpsReportApiModal(
          coorperateId: AppConstants.employeeLoginName.toString(),
          empCode: event.empCode,
          userName: "",
          date: employeeSelectedGpsDate != null
              ? employeeSelectedGpsDate.toString().substring(0, 11)
              : event.date.toString(),
        ));
        if (result.runtimeType == String) {
          isPolylineCreated = true;
          emit(AdminGpsReportGetRouteErrorState(msg: result));
        } else {
          try {
            // //log(result.length.toString());
            // await listToSet(result);
            startingpoint = LatLng(double.parse(result[0]["lan"]),
                double.parse(result[0]["long"]));

            sortByTime(result);
            await Future.delayed(
              const Duration(
                seconds: 1,
              ),
              () async => await findPolyLine(),
            );
            // //log("${result.length}-${distance.length}");

            isPolylineCreated = true;
            emit(AdminGpsReportPolyLineAddedState());
          } catch (e) {
            // //log(e.toString());
            // //log(" erro{result.length}-${distance.length}");

            isPolylineCreated = true;
            emit(AdminGpsReportPolyLineErrorState(msg: e.toString()));
          }
        }
      },
    );
  }

  //// variables ////
  List<dynamic> allEmployees = [];
  List<dynamic> reportList = [];
  String userImage = '';
  List<dynamic> tempList = [];
  TextEditingController searchController = TextEditingController();
  TextEditingController selectedDateController = TextEditingController();
  DateTime? employeeSelectedGpsDate;
  String? selectedDate;
  bool isSelected = false;

  DateTime? tempDate;
  // int selectedEmployeeCode = -1;
  // int selectedPrevoiusEmployeeCode = -1;
  TextEditingController searchDropDownController = TextEditingController();
  LatLng center = const LatLng(20.5937, 78.9629);
  GoogleMapsPolyline googleMapPolyline = GoogleMapsPolyline();
  List<Polyline> polyline = [];
  List<dynamic> employeeRoutes = [];
  List<LatLng> routeCoords = [];
  List<Marker> markersList = [];
  List<double> distance = [];
  double totalDistance = 0;
  String totalTime = "0";
  LatLng startingpoint = const LatLng(20.5937, 78.9629);
  GoogleMapController? mapController;
  bool isPolylineCreated = false;
  double zoom = 10;

  Set<Map<double, double>> locations = {};
  //// Function ////

  void searchEmployee() {
    reportList.clear();
    for (int i = 0; i < tempList.length; i++) {
      if (tempList[i]["empname"]
              .toLowerCase()
              .contains(searchController.text.trim().toLowerCase()) ||
          tempList[i]["Empcode"]
              .toString()
              .toLowerCase()
              .contains(searchController.text.trim().toLowerCase())) {
        reportList.add(tempList[i]);
      }
    }
  }

  void onMapCreated(controller) {
    mapController = controller;
    mapController?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
        target: LatLng(center.latitude, center.longitude), zoom: 5.0)));
    routeCoords.clear();
    markersList.clear();
    // departure = detail.result;
    // departureController.text = detail.result.name;
  }

  computePath(LatLng arrival, LatLng departure) async {
    PointLatLng origin = PointLatLng(arrival.latitude, arrival.longitude);
    PointLatLng destination =
        PointLatLng(departure.latitude, departure.longitude);
    final polylinePoints = PolylinePoints();

    try {
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
          request: PolylineRequest(
              alternatives: false,
              origin: origin,
              destination: destination,
              mode: TravelMode.driving),
          googleApiKey: ApiConstants.mapKey);

      routeCoords = result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
    } catch (e) {
      routeCoords = [arrival];
    }

    polyline.add(Polyline(
        polylineId: PolylineId('$arrival - $departure'),
        visible: true,
        points: routeCoords,
        width: 6,
        color: appColors.primaryColor,
        startCap: Cap.roundCap,
        endCap: Cap.buttCap));

    mapController?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
        target: LatLng(startingpoint.latitude, startingpoint.longitude),
        zoom: 14.0.h)));
  }

  findPolyLine() async {
    dev.log(employeeRoutes.toString());
    // List<LatLng> temp = [];
    int timeTaken = 0;

    startingpoint = LatLng(double.parse(employeeRoutes[0]["lan"]),
        double.parse(employeeRoutes[0]["long"]));
    if (employeeRoutes.length == 1) {
      Marker marker = Marker(
          markerId: const MarkerId('Start '),
          draggable: false,
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueYellow),
          infoWindow: InfoWindow(
              title: "${employeeRoutes[0]["empname"]} ",
              snippet: "${employeeRoutes[0]["location"]}"),
          onTap: () {
            //////print('this is where you will arrive');
          },
          position: startingpoint);
      markersList.add(marker);

      mapController?.animateCamera(CameraUpdate.newCameraPosition(
          CameraPosition(
              target: LatLng(startingpoint.latitude, startingpoint.longitude),
              zoom: 14.5.h)));
    } else if (employeeRoutes.length == 2) {
      Marker marker = Marker(
          markerId: const MarkerId('Start '),
          draggable: false,
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueYellow),
          infoWindow: InfoWindow(
              title: "${employeeRoutes[0]["empname"]} ",
              snippet: "${employeeRoutes[0]["location"]}"),
          onTap: () {
            //////print('this is where you will arrive');
          },
          position: startingpoint);
      markersList.add(marker);
      Marker marker2 = Marker(
          markerId: const MarkerId('Start '),
          draggable: false,
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          infoWindow: InfoWindow(
              title: "${employeeRoutes[0]["empname"]} ",
              snippet: "${employeeRoutes[0]["location"]}"),
          onTap: () {
            //////print('this is where you will arrive');
          },
          position: startingpoint);
      markersList.add(marker2);

      mapController?.animateCamera(CameraUpdate.newCameraPosition(
          CameraPosition(
              target: LatLng(startingpoint.latitude, startingpoint.longitude),
              zoom: 14.5.h)));
    }
    //log("result=${employeeRoutes.length}");

    for (int i = 0; i < employeeRoutes.length - 1; i++) {
      double distances = 0;
      LatLng arrival = LatLng(double.parse(employeeRoutes[i]["lan"]),
          double.parse(employeeRoutes[i]["long"]));
      LatLng departure = LatLng(double.parse(employeeRoutes[i + 1]["lan"]),
          double.parse(employeeRoutes[i + 1]["long"]));

      try {
        final result = calculateDistance(arrival.latitude, arrival.longitude,
            departure.latitude, departure.longitude);
        distances = double.parse(result);
      } catch (e) {
        timeTaken += 0;
        distances += 0;
      }

      // //log(distances.toString());
      totalDistance += distances;
      final split = distances.toString().split(".");
      if (split[1].length > 2) {
        distances = double.parse("${split[0]}.${split[1].substring(0, 2)}");
      }
      distance.add(distances);

      if (i == 0) {
        Marker marker = Marker(
            markerId: MarkerId('Start $i'),
            draggable: false,
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueGreen),
            infoWindow: InfoWindow(
                title: "${employeeRoutes[i]["empname"]} ",
                snippet: "${employeeRoutes[i]["location"]}"),
            onTap: () {
              //////print('this is where you will arrive');
            },
            position: arrival);
        markersList.add(marker);
      } else if (i == employeeRoutes.length - 2) {
        // //log("keriyo $i");
        Marker marker2 = Marker(
            markerId: MarkerId('End ${i + 1}'),
            draggable: false,
            icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueYellow),
            infoWindow: InfoWindow(
                title: "${employeeRoutes[i + 1]["empname"]} ",
                snippet: "${employeeRoutes[i + 1]["location"]}"),
            onTap: () {
              //////print('this is where you will arrive');
            },
            position: departure);

        markersList.add(marker2);
      } else {
        Marker marker3 = Marker(
            markerId: MarkerId('in Between $i'),
            draggable: false,
            infoWindow: InfoWindow(
                title: "${employeeRoutes[i]["empname"]} ",
                snippet: "${employeeRoutes[i]["location"]}"),
            onTap: () {
              //////print('this is where you will arrive');
            },
            position: arrival);
        markersList.add(marker3);
      }
      await computePath(arrival, departure);
    }
    final split = totalDistance.toString().split(".");
    if (split[1].length > 2) {
      totalDistance = double.parse("${split[0]}.${split[1].substring(0, 2)}");
    }
    Duration duration = Duration(seconds: timeTaken);
    totalTime =
        "${duration.toString().substring(0, 4)} ${duration.inHours < 1 ? "Minutes" : "Hours"}";
  }

  String calculateDistance(lat1, lon1, lat2, lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 -
        c((lat2 - lat1) * p) / 2 +
        c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
    return "${(12742 * asin(sqrt(a)))}";
  }

  sortByTime(List<dynamic> arr) {
    for (int i = 0; i < arr.length; i++) {
      for (int j = 0; j < arr.length; j++) {
        int sum1 = stringToIntTime(arr[i]["time"]);
        int sum2 = stringToIntTime(arr[j]["time"]);
        if (sum1 < sum2) {
          var temp = arr[i];
          arr[i] = arr[j];
          arr[j] = temp;
        }
      }
    }
    employeeRoutes.addAll(arr);

    // return sum1 > sum2 ? a : b;
  }

  timeDifference(String time1, String time2) {
    int time1Sum = stringToIntTime(time1);
    int time2Sum = stringToIntTime(time2);
    int difference = 0;
    if (time1Sum > time2Sum) {
      difference = time1Sum - time2Sum;
    } else if (time2Sum > time1Sum) {
      difference = time2Sum - time1Sum;
    }
    int minutes = difference ~/ 60;
    int seconds = (difference - (minutes * 60));
    Duration duration = Duration(minutes: seconds, hours: minutes);
    return duration.toString().substring(0, 4);
  }

  int stringToIntTime(String time) {
    List<String> splited = time.split(":");

    return (int.parse(splited[0]) * 60) + int.parse(splited[1]);
  }

  distanceCalculator() async {
    double distances = 0;
    LatLng? origin;
    LatLng? desti;
    for (int i = 0; i < employeeRoutes.length; i++) {
      dev.log("length=$i ${employeeRoutes[i]["Remark1"]}  ");
      if (employeeRoutes[i]["Remark1"] == "Live Tracking") {
        dev.log(
            "length=$i ${employeeRoutes[i]["Remark1"]} - ${employeeRoutes[i]["lan"]}, ${employeeRoutes[i]["long"]} ");
        if (origin == null) {
          origin = LatLng(double.parse(employeeRoutes[i]["lan"]),
              double.parse(employeeRoutes[i]["long"]));
        } else if (desti == null) {
          desti = LatLng(double.parse(employeeRoutes[i]["lan"]),
              double.parse(employeeRoutes[i]["long"]));

          try {
            final result = calculateDistance(origin.latitude, origin.longitude,
                desti.latitude, desti.longitude);
            distances = double.parse(result);
            origin = desti;
            desti = null;
          } catch (e) {
            distances += 0;
          }
          // //log(distances.toString());
          totalDistance += distances;
        }
      }
    }
    final split = totalDistance.toString().split(".");
    if (split[1].length > 2) {
      totalDistance = double.parse("${split[0]}.${split[1].substring(0, 2)}");
    }
  }
}
