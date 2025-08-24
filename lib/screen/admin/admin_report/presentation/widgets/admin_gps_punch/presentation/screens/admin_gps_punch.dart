import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/bloc/admin_gps_punch_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/screens/widgets/admin_gps_punch_view_all/screens/admin_gps_punch_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminGpsPunch extends StatelessWidget {
  const AdminGpsPunch({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminGpsPunchBloc>(context);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppConstants.customAppBar(ctx: context, title: "GPS Punch"),
        body: ListView(
          children: [
            SizedBox(height: 10.h),
            BlocBuilder<AdminGpsPunchBloc, AdminGpsPunchState>(
              builder: (context, state) {
                return AppConstants.customTextField(
                  hint: "Select Date",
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
                      gpsContr
                          .add(AdminGpsPunchDateSelectedEvent(date: picked));
                    }
                  },
                );
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                        onPressed: () {
                          gpsContr.add(AdminGpsPunchGetClickedEvent());
                        },
                        style: ButtonStyle(
                            minimumSize: WidgetStatePropertyAll(
                                Size(double.infinity, 40.h)),
                            shape: const WidgetStatePropertyAll(
                                ContinuousRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)))),
                            backgroundColor: const WidgetStatePropertyAll(
                                appColors.primaryColor)),
                        child:
                            BlocListener<AdminGpsPunchBloc, AdminGpsPunchState>(
                          listener: (context, state) {
                            if (state
                                is AdminGpsPunchGetClickedFieldErrorState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false);
                            } else if (state is AdminGpsPunchGetClickedState) {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const AdminGpsPunchAll(),
                                  ));
                            }
                          },
                          child: Text(
                            "Gps Punch Report",
                            style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 15.h,
                                fontWeight: FontWeight.w500),
                          ),
                        )),
                  ),
                ],
              ),
            )
          ],
        ));
  }
}
