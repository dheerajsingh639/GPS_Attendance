import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/widgets/monthly_submit_reports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MonthlyReports extends StatelessWidget {
  const MonthlyReports({super.key});
  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    Future<void> selectDate(bool isFromDate) async {
      final DateTime? selectedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2101),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light().copyWith(
              primaryColor: Colors.orange,
              buttonTheme:
                  const ButtonThemeData(textTheme: ButtonTextTheme.primary),
            ),
            child: child!,
          );
        },
      );

      if (selectedDate != null) {
        homeContr.add(
            EmployeeMonthlyReportMonthSetEvent(selectedDate: selectedDate));
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Monthly Report"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
                    builder: (context, state) {
                      return TextFormField(
                        readOnly: true,
                        onTap: () => selectDate(true),
                        decoration: InputDecoration(
                          labelText: 'Select a month',
                          hintText: 'Select From Date',
                          suffixIcon: Icon(Icons.calendar_month),
                          suffixIconConstraints: BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        controller: homeContr.employeeMonthlyDateController,
                      );
                    },
                  ),
                )
              ],
            ),
            SizedBox(height: 40.h),
            SizedBox(
              width: 345.h,
              height: 50.h,
              child: BlocConsumer<HomeScreenBloc, HomeScreenState>(
                  listener: (context, state) {
                if (state is GotEmployeeMonthlyReportState) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MonthlySubmitReports()));
                } else if (state is GotEmployeeMonthlyReportErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                }
              }, builder: (context, state) {
                if (state is LoadingEmployeeMonthlyReportState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return ElevatedButton(
                  onPressed: () {
                    if (homeContr.employeeMonthlyDateController.text.isNotEmpty || homeContr.employeeMonthlyDateController.text != "") {
                      homeContr.add(GetEmployeeMonthlyReportEvent());
                    } else {
                      AppConstants.customSnackBar(
                          ctx: context,
                          msg: "Please Select a date",
                          isSuccess: false);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Attendance Report',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
