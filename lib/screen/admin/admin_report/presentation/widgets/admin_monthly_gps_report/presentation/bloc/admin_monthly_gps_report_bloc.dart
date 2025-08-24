import 'dart:math';

import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/data/model/admin_monthly_gps_report_api_model.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/data/model/admin_monthly_gps_report_model.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/data/repository/admin_monthly_gps_report_api.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'admin_monthly_gps_report_event.dart';
part 'admin_monthly_gps_report_state.dart';

class AdminMonthlyGpsReportBloc
    extends Bloc<AdminMonthlyGpsReportEvent, AdminMonthlyGpsReportState> {
  AdminMonthlyGpsReportBloc() : super(AdminMonthlyGpsReportInitialState()) {
    on<AdminGetMonthlyGpsDateSelectClickedEvent>(
      (event, emit) {
        dateSelector(event.index, event.ctx);
        emit(AdminMonthlyGpsReportInitialState());
      },
    );
    on<AdminGetMonthlyGpsReportViewDetailsClickedEvent>(
      (event, emit) {
        monthlyGpsTrackingReportDateWiseOfSelectedUser =
            monthlyGpsTrackingReportDateWise[event.empCode]!;
        emit(AdminMonthlyGpsReportInitialState());
      },
    );
    on<AdminGetMonthlyGpsReportvariableClearEvent>(
      (event, emit) {
        clearAll();
        emit(AdminMonthlyGpsReportInitialState());
      },
    );
    on<AdminGetMonthlyGpsReportClickedEvent>((event, emit) async {
      final checkField = checkFields();
      if (checkField != "Success") {
        emit(AdminMonthlyGpsReportFieldErrorState(msg: checkField));
      } else {
        monthlyGpsTrackingReport.clear();
        monthlyGpsTrackingReportDateWise.clear();
        tempMonthlyGpsTrackingReport.clear();
        emit(AdminMonthlyGpsReportLoadingReportState());
        final obj = AdminMonthlyGpsReportModel(
            fromDate: fromDateController.text.trim(),
            toDate: toDateController.text.trim(),
            empCode: AppConstants.userType == "Emp"
                ? AppConstants.employeeCode.toString()
                : "All Employee");
        final result = await AdminMonthlyGpsReportApi.getMonthlyGpsReport(obj);
        if (result.runtimeType == String) {
          emit(AdminMonthlyGpsReportFieldErrorState(msg: result));
        } else {
          await categorize(result);

          emit(AdminMonthlyGpsReportGotSuccessState());
        }
      }
    });
    on<AdminGetMonthlyGpsReportSearchEvent>(
      (event, emit) {
        search();
        emit(AdminMonthlyGpsReportSearchState());
      },
    );
  }
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController searchController = TextEditingController();
  List<AdminMonthlyGpsReportApiModel> monthlyGpsTrackingReport = [];
  List<AdminMonthlyGpsReportApiModel> tempMonthlyGpsTrackingReport = [];
  Map<String, Map<String, AdminMonthlyGpsReportApiModel>>
      monthlyGpsTrackingReportDateWise = {};
  Map<String, AdminMonthlyGpsReportApiModel>
      monthlyGpsTrackingReportDateWiseOfSelectedUser = {};

  String checkFields() {
    if (fromDateController.text.trim().isEmpty) {
      return "Please Select From date";
    } else if (toDateController.text.trim().isEmpty) {
      return "Please Select To date";
    } else if (rateController.text.trim().isEmpty) {
      return "Please Enter the Convenynce Rate";
    }
    return "Success";
  }

  Future<void> dateSelector(int index, BuildContext context) async {
    final DateTime? picked = await showAdaptiveDialog(
      context: context,
      builder: (context) {
        return DatePickerDialog(
            initialEntryMode: DatePickerEntryMode.calendarOnly,
            firstDate: DateTime(1900),
            initialDate: DateTime.now(),
            lastDate: DateTime.now());
      },
    );
    if (picked != null) {
      if (index == 0) {
        fromDateController.text =
            "${picked.year}-${picked.month}-${picked.day}";
      } else if (index == 1) {
        toDateController.text = "${picked.year}-${picked.month}-${picked.day}";
      }
    }
  }

  Future<void> categorize(List<AdminMonthlyGpsReportApiModel> arr) async {
    Map<String, Map<String, List<AdminMonthlyGpsReportApiModel>>> tempList = {};
    for (int i = 0; i < arr.length; i++) {
      if (!tempList.containsKey(arr[i].empCode)) {
        tempList[arr[i].empCode] = {};
      }
      if (!tempList[arr[i].empCode]!.containsKey(arr[i].date)) {
        tempList[arr[i].empCode]![arr[i].date] = [];
      }
      tempList[arr[i].empCode]![arr[i].date]!.add(arr[i]);
    }

    await categorizeHelper(tempList);
    // log(tempList.toString());
    // log(tempList.entries.first.value.length.toString());
  }

  Future<void> categorizeHelper(
      Map<String, Map<String, List<AdminMonthlyGpsReportApiModel>>>
          report) async {
    Map<String, Map<String, AdminMonthlyGpsReportApiModel>> tempList = {};
    await Future.forEach(
      report.entries,
      (element) async {
        tempList[element.key] = {};
        // print(" ${element.value.entries.first.value.first.name}");

        await Future.forEach(
          element.value.entries,
          (element1) async {
            tempList[element.key]![element1.key] =
                await getDailyReport(element1.value);
          },
        );
      },
    );

    monthlyGpsTrackingReportDateWise = tempList;
    getMonthlyReport();
  }

  void getMonthlyReport() {
    // log("data irha= $monthlyGpsTrackingReportDateWise");
    monthlyGpsTrackingReportDateWise.forEach(
      (key, value) {
        List<String> timeToCalculate = [];
        double distance = 0;
        int time = 0;
        value.forEach(
          (key, value) {
            timeToCalculate.add(value.workingTime.toString());
            distance += double.parse(value.totalDistance.toString());
            time += int.parse(value.time.toString());
          },
        );
        final data = value.entries.first.value;
        final distanceInKm = distance.toStringAsFixed(2);
        double amount =
            double.parse(distanceInKm) * int.parse(rateController.text.trim());

        final obj = AdminMonthlyGpsReportApiModel(
          image: data.image,
          empCode: data.empCode,
          dept: data.dept,
          designation: data.designation,
          name: data.name,
          lat: data.lat,
          long: data.long,
          location: data.location,
          time: timeConverter(time),
          date: data.date,
          workingTime: sumTimeStrings(timeToCalculate),
          totalDistance: "$distanceInKm KM",
          convienceAmt: "${amount.toStringAsFixed(2)}/-",
        );
        monthlyGpsTrackingReport.add(obj);
      },
    );
    //print("last list=$monthlyGpsTrackingReport");
    tempMonthlyGpsTrackingReport.addAll(monthlyGpsTrackingReport);
  }

  Future<AdminMonthlyGpsReportApiModel> getDailyReport(
      List<AdminMonthlyGpsReportApiModel> report) async {
    double distance = 0;
    int timetaken = 0;
    for (int i = 0; i < report.length - 1; i++) {
      try {
        final result = await calculateDistance(
            double.parse(report[i].lat),
            double.parse(report[i].long),
            double.parse(report[i + 1].lat),
            double.parse(report[i + 1].long));
        distance += double.parse(result[1]);
      } catch (e) {
        distance += 0;
      }
      // print("index ${i + 1} distance=${distance} time=${report[i].time}");
      try {
        timetaken +=
            timeDifference(report[i].time, report[i + 1].time, true) as int;
      } catch (e) {
        timetaken += 0;
      }
    }
    // print("distance before=${distance.toStringAsFixed(2)}");
    distance = double.parse(distance.toStringAsFixed(2));
    // final split = distance.toString().split(".");
    // if (split[1].length > 2) {
    //   distance = double.parse("${split[0]}.${split[1].substring(0, 2)}");
    // }
    // print("distance after=$distance");

    AdminMonthlyGpsReportApiModel ret = AdminMonthlyGpsReportApiModel(
        image: report[0].image,
        empCode: report[0].empCode,
        dept: report[0].dept,
        designation: report[0].designation,
        name: report[0].name,
        lat: report[0].lat,
        long: report[0].long,
        location: report[0].location,
        time: "$timetaken",
        date: report[0].date,
        workingTime: timeConverter(timetaken),
        // timeDifference(report[0].time, report[report.length - 1].time, false),
        totalDistance: "$distance",
        convienceAmt: "");
    return ret;
  }

  Future<List<String>> calculateDistance(lat1, lon1, lat2, lon2) async {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 -
        c((lat2 - lat1) * p) / 2 +
        c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;

    return [
      "0",
      "${(12742 * asin(sqrt(a)))}",
    ];
  }

  Future<List<String>> distanceCalculator(
      String arrival, String departure) async {
// send location in lat,long format
    int timeTaken = 0, distances = 0;
    try {
      Dio dio = Dio();
      Response response = await dio.get(
          "https://maps.googleapis.com/maps/api/distancematrix/json?destinations=$departure&origins=$arrival&mode=driving&key=${ApiConstants.mapKey}");
      // //print(" result from matrix=${response.data}");
      timeTaken += int.parse(response.data["rows"][0]["elements"][0]["duration"]
              ["value"]
          .toString());
      distances = int.parse(response.data["rows"][0]["elements"][0]["distance"]
              ["value"]
          .toString());
    } catch (e) {
      timeTaken += 0;
      distances += 0;
      // //print("Error = ${e.toString()}");
    }

    return ["$timeTaken", "$distances"];
  }

  String timeConverter(int time) {
// coming in seconds
    Duration temp = Duration(seconds: time);
    final split = temp.toString().split(":");
    return "${split[0]}:${split[1]}";
  }

  double distanceConverter(double distance) {
// coming in meters
    // double temp = distance / 1000;
    // //print("$temp before=$distance");
    return distance;
  }

  clearAll() {
    monthlyGpsTrackingReport.clear();
    tempMonthlyGpsTrackingReport.clear();
    monthlyGpsTrackingReportDateWise.clear();
    fromDateController.clear();
    toDateController.clear();
    rateController.clear();
    searchController.clear();
  }

  timeDifference(String time1, String time2, bool isInInt) {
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
    if (isInInt) {
      return duration.inSeconds;
    } else {
      final splitted = duration.toString().split(":");
      return "${splitted[0]}:${splitted[1]}";
    }
  }

  int stringToIntTime(String time) {
    List<String> splited = time.split(":");

    return (int.parse(splited[0]) * 60) + int.parse(splited[1]);
  }

  String sumTimeStrings(List<String> timeStrings) {
    int totalSeconds = 0;

    for (String timeStr in timeStrings) {
      try {
        List<String> parts = timeStr.split(":");
        if (parts.length != 2) {
          throw FormatException("Invalid time format: $timeStr");
        }

        int hours = int.parse(parts[0]);
        int minutes = int.parse(parts[1].substring(0, 2));

        totalSeconds += hours * 3600 + minutes * 60;
      } catch (e) {
        throw FormatException("Error parsing time string: $timeStr - $e");
      }
    }

    int totalHours = totalSeconds ~/ 3600; // Integer division
    int totalMinutes = (totalSeconds % 3600) ~/ 60;

    // Ensure minutes are within 0-59 range, handle overflow to hours
    if (totalMinutes >= 60) {
      totalHours += totalMinutes ~/ 60;
      totalMinutes = totalMinutes % 60;
    }

    return "${totalHours.toString().padLeft(2, '0')}:${totalMinutes.toString().padLeft(2, '0')}";
  }

  search() {
    monthlyGpsTrackingReport.clear();
    for (int i = 0; i < tempMonthlyGpsTrackingReport.length; i++) {
      if (tempMonthlyGpsTrackingReport[i]
          .name
          .toLowerCase()
          .contains(searchController.text.trim().toLowerCase())) {
        monthlyGpsTrackingReport.add(tempMonthlyGpsTrackingReport[i]);
      }
    }
  }
}
