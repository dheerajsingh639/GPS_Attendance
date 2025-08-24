import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/screens/widgets/admin_monthly_report_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminMonthlyReport extends StatelessWidget {
  const AdminMonthlyReport({super.key});

  @override
  Widget build(BuildContext context) {
    final adminMonthlycontr = context.read<AdminMonthlyReportBloc>();

    return Scaffold(
      appBar: AppConstants.customAppBar(ctx: context, title: "Monthly Report"),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: 10.h,
          ),
        BlocBuilder<AdminMonthlyReportBloc, AdminMonthlyReportState>(
          builder: (context, state) {
            return AppConstants.customTextField(
              controller: adminMonthlycontr.selectedDateController,
              hint: "Select a date",
              label: adminMonthlycontr.tempDate != null
                  ? adminMonthlycontr.tempDate.toString().substring(0, 11)
                  : "Select a Date",
              isReadOnly: true,
              onTap: () async {
                final DateTime? picked = await showAdaptiveDialog(
                  context: context,
                  builder: (context) {
                    return DatePickerDialog(
                      initialEntryMode: DatePickerEntryMode.calendarOnly,
                      firstDate: DateTime(1900),
                      initialDate: DateTime.now(),
                      lastDate: DateTime.now(),
                    );
                  },
                );
                if (picked != null) {
                  adminMonthlycontr.add(
                    AdminMonthlyReportDateSelectedEvent(selectedDate: picked),
                  );
                }
              },
              suffix: GestureDetector(
                onTap: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                  );
                  if (picked != null) {
                    adminMonthlycontr.add(
                      AdminMonthlyReportDateSelectedEvent(selectedDate: picked),
                    );
                  }
                },
                child: Icon(Icons.calendar_month),

              ),
              suffixConstraints: const BoxConstraints(
                minWidth: 32,
                minHeight: 32,
              ),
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
                        if (adminMonthlycontr.isSelected) {
                          adminMonthlycontr.add(GetAdminMonthlyReportEvent());
                          // adminMonthlycontr
                          //     .add(AdminMonthlyReportVariableClearEvent());
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const AdminMonthlyReportAll(),
                          ));
                        } else {
                          AppConstants.customSnackBar(
                              ctx: context,
                              msg: "Please select a Date",
                              isSuccess: false);
                        }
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
                      child: Text(
                        "Attendace Report",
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
      ),
    );
  }
}
