import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/screens/widgets/admin_gps_report_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminGpsReport extends StatelessWidget {
  const AdminGpsReport({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminGpsReportBloc>(context);
    gpsContr.selectedDateController.clear();
    gpsContr.tempDate = null;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "GPS Report"),
      body: BlocConsumer<AdminGpsReportBloc, AdminGpsReportState>(
        listener: (context, state) {
          if (state is GotAdminGpsReportAllEmployeesErrorState) {
            AppConstants.customSnackBar(
                ctx: context, msg: state.msg, isSuccess: false);
          }
        },
        builder: (context, state) {
          if (state is LoadingAdminGpsReportAllEmployeesState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is GotAdminGpsReportAllEmployeesErrorState) {
            return Center(
                child: Padding(
              padding: EdgeInsets.all(100.w),
              child: ElevatedButton(
                  onPressed: () {
                    gpsContr.add(GetAdminGpsReportAllEmployeesEvent());
                  },
                  style: ButtonStyle(
                      minimumSize:
                          WidgetStatePropertyAll(Size(double.infinity, 40.h)),
                      shape: const WidgetStatePropertyAll(
                          ContinuousRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                      backgroundColor: const WidgetStatePropertyAll(
                        appColors.primaryColor,
                      )),
                  child: Text(
                    "Try Again",
                    style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: 15.h,
                        fontWeight: FontWeight.w500),
                  )),
            ));
          }
          return ListView(
            children: [
              SizedBox(height: 10.h),
              AppConstants.customTextField(
                hint: "Select Date",
                label: gpsContr.tempDate != null
                    ? gpsContr.tempDate.toString().substring(0, 11)
                    : "Select Date",
                controller: gpsContr.selectedDateController,
                isReadOnly: true,
                suffix: Icon(Icons.calendar_month),
                suffixConstraints: const BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
                onTap: () async {
                  final DateTime? picked = await showDialog(
                    context: context,
                    builder: (context) {
                      return DatePickerDialog(
                          firstDate: DateTime(2000),
                          initialDate: DateTime.now(),
                          initialEntryMode: DatePickerEntryMode.calendarOnly,
                          lastDate: DateTime.now());
                    },
                  );
                  if (picked != null) {
                    gpsContr.add(AdminGpsReportDateSelectedEvent(date: picked));
                  }
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                          onPressed: () {
                            if (
                                // gpsContr.selectedEmployeeCode != -1 &&
                                gpsContr.tempDate != null) {
                              gpsContr.add(GetAdminGpsReportEvent());
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const AdminGpsReportAll(),
                                  ));
                            }
                            // else if (
                            //   gpsContr.selectedEmployeeCode == -1) {
                            //   AppConstants.customSnackBar(
                            //       ctx: context,
                            //       msg: "Please Select employee",
                            //       isSuccess: false);
                            // }
                            else if (gpsContr.tempDate == null) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: "Please Select a date",
                                  isSuccess: false);
                            }
                          },
                          style: ButtonStyle(
                              minimumSize: WidgetStatePropertyAll(
                                  Size(double.infinity, 40.h)),
                              shape: const WidgetStatePropertyAll(
                                  ContinuousRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10)))),
                              backgroundColor: const WidgetStatePropertyAll(
                                appColors.primaryColor,
                              )),
                          child: Text(
                            "GPS Report",
                            style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 15.h,
                                fontWeight: FontWeight.w500),
                          )),
                    ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
