import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/screens/widgets/admin_salary_report_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminSalaryReport extends StatelessWidget {
  const AdminSalaryReport({super.key});

  @override
  Widget build(BuildContext context) {
    final adminSalaryContr = BlocProvider.of<AdminSalaryReportBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
        ctx: context,
        onPressed: () {
          Navigator.pop(context);
          adminSalaryContr.add(ClearAdminSalaryVariableEvent());
        },
        title: "Salary Report",
      ),
      body: Column(
        children: [
          SizedBox(
            height: 10.h,
          ),
          BlocBuilder<AdminSalaryReportBloc, AdminSalaryReportState>(
            builder: (context, state) {
              return AppConstants.customTextField(
                controller: adminSalaryContr.selectedDateController,
                hint: "Select Month",
                label: "Select Month",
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
                    adminSalaryContr.add(
                        AdminSalaryReportDatePickedEvent(pickedDate: picked));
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
                        if (adminSalaryContr.isSelected) {
                          adminSalaryContr.add(GetAdminSalaryReportEvent());
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const AdminSalaryReportAll(),
                          ));
                        } else {
                          AppConstants.customSnackBar(
                              ctx: context,
                              msg: "Please Select a Date",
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
                            appColors.primaryColor,
                          )),
                      child: Text(
                        "Show Salary",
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
