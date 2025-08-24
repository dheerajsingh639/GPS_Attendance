import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/widgets/salary_submit_reports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SalaryReportScreen extends StatefulWidget {
  const SalaryReportScreen({super.key});

  @override
  _SalaryReportScreenState createState() => _SalaryReportScreenState();
}

class _SalaryReportScreenState extends State<SalaryReportScreen> {
  DateTime? _selectedDate;
  final _dateFormat = DateFormat('yyyy-MM-dd');

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    Future<void> selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: _selectedDate ?? DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime.now(),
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
      if (picked != null && picked != _selectedDate) {
        _selectedDate = picked;
        homeContr.add(
            EmployeeMonthlySalaryReportMonthSetEvent(selectedDate: picked));
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: 'Salary Report'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BlocBuilder<HomeScreenBloc, HomeScreenState>(
              builder: (context, state) {
                return TextFormField(
                  readOnly: true,
                  onTap: () => selectDate(context),
                  decoration: InputDecoration(
                    labelText: 'Select Date',
                    hintText: 'Select Date',
                    suffixIcon: Icon(Icons.calendar_month),
                    suffixIconConstraints: BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  initialValue: _selectedDate != null ? _dateFormat.format(_selectedDate!) : '',
                );
              },
            ),
            SizedBox(
              height: 40.h,
            ),
            // TextFormField(
            //   readOnly: true,
            //   onTap: () => selectDate(context),
            //   decoration: InputDecoration(
            //     labelText: 'Select Date',
            //     hintText: 'Select Date',
            //     suffixIcon:
            //         const Icon(Icons.calendar_today, color: Colors.black),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(8.0),
            //     ),
            //   ),
            //   controller: TextEditingController(
            //     text: _selectedDate != null
            //         ? _dateFormat.format(_selectedDate!)
            //         : '',
            //   ),
            // ),
            BlocConsumer<HomeScreenBloc, HomeScreenState>(
                listener: (context, state) {
              if (state is GotEmployeeMonthlySalaryState) {
                _selectedDate = null;
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SalarySubmitReports()));
              } else if (state is GotEmployeeMonthlyReportErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            }, builder: (context, state) {
              if (state is LoadingEmployeeMonthlySalaryState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return ElevatedButton(
                onPressed: () {
                  if (_selectedDate != null) {
                    homeContr.add(GetEmployeeMonthlySalaryReportEvent());
                  } else {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "Please Select a date",
                        isSuccess: false);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.primaryColor,
                  minimumSize: const Size(350, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Show Salary',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
