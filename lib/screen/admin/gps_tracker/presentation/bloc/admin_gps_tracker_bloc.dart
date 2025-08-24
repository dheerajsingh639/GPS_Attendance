import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/gps_tracker/data/model/admin_gps_tracker_update_model.dart';
import 'package:biometrics/screen/admin/gps_tracker/data/repository/admin_gps_tracker_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

part 'admin_gps_tracker_event.dart';
part 'admin_gps_tracker_state.dart';

class AdminGpsTrackerBloc
    extends Bloc<AdminGpsTrackerEvent, AdminGpsTrackerState> {
  AdminGpsTrackerBloc() : super(AdminGpsTrackerInitialState()) {
    on<AdminGpsTrackerGetAllEvent>((event, emit) async {
      tempGpsList.clear();
      gpsList.clear();
      searchController.clear();
      emit(AdminGpsTrackerGettingState());
      final result = await AdminGpsTrackerApi.getGpsTrackerList();
      if (result.runtimeType == String) {
        emit(AdminGpsTrackerGotErrorState(msg: result));
      } else {
        gpsList.addAll(result);
        tempGpsList.addAll(result);
        emit(AdminGpsTrackerGotSuccessState());
      }
    });
    on<AdminGpsTrackerUpdateGpsTrackerEvent>(
      (event, emit) async {
        final obj = AdminGpsTrackerUpdateModel(
            loginName: AppConstants.employeeLoginName.toString(),
            userName: AppConstants.employeeCode.toString(),
            empcode: event.data["Empcode"],
            status: event.index == gpsTimeList.length ||
                    event.data["GpsActive"] == 0
                ? event.data["GpsActive"] == 0
                    ? "1"
                    : "0"
                : "${event.data["GpsActive"]}",
            minutes: gpsTimeListToSend[event.index]);
        final result = await AdminGpsTrackerApi.updateGpsTrackerList(obj);
        if (result.runtimeType == String) {
          emit(AdminGpsTrackerUpdateErrorState(msg: result));
        } else {
          emit(AdminGpsTrackerUpdateSuccessState());
          add(AdminGpsTrackerGetAllEvent());
        }
      },
    );
    on<AdminGpsTrackerSearchEvent>(
      (event, emit) {
        search();
        emit(AdminGpsTrackerSearchState());
      },
    );
  }
  final TextEditingController searchController = TextEditingController();
  List<dynamic> gpsList = [];
  List<dynamic> tempGpsList = [];
  List<dynamic> gpsTimeList = [
    "1 Minute",
    "3 Minutes",
    "5 Minutes",
    "10 Minutes",
    "15 Minutes",
    "30 Minutes",
    "45 Minutes",
    "1 Hour",
    "2 Hour",
  ];
  List<dynamic> gpsTimeListToSend = [
    "1",
    "3",
    "5",
    "10",
    "15",
    "30",
    "45",
    "60",
    "120",
    "0",
  ];


  void search() {
    gpsList.clear();

    final query = searchController.text.trim().toLowerCase();

    for (final emp in tempGpsList) {
      final name = (emp["EmpName"] ?? "").toString().toLowerCase();
      final code = (emp["EmpCode"] ?? "").toString().toLowerCase();

      if (name.contains(query) || code.contains(query)) {
        gpsList.add(emp);
      }
    }
  }


  customAlertDialog(dynamic data, BuildContext context) {
    return SizedBox(
      height: 180.h,
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(
            gpsTimeList.length,
            (index) {
              return GestureDetector(
                onTap: () {
                  add(AdminGpsTrackerUpdateGpsTrackerEvent(
                      data: data, index: index));
                  Navigator.of(context).pop();
                },
                child: Column(
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(gpsTimeList[index]),
                    index == gpsTimeList.length - 1
                        ? const SizedBox()
                        : const Divider()
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
