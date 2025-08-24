import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/widgets/employee_gps_submit_report.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GPSReportScreen extends StatelessWidget {
  const GPSReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "GPS Report"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Date Picker TextField
            BlocBuilder<HomeScreenBloc, HomeScreenState>(
              builder: (context, state) {
                return TextFormField(
                  readOnly: true,
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                      builder: (BuildContext context, Widget? child) {
                        return Theme(
                          data: ThemeData.light().copyWith(
                            primaryColor: Colors.orange,
                            buttonTheme: const ButtonThemeData(
                              textTheme: ButtonTextTheme.primary,
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (picked != null) {
                      homeContr.add(EmployeeGpsReportDateSelectedEvent(
                          selectedDate: picked));
                    }
                  },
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
                  controller: homeContr.employeeGpsController,
                );
              },
            ),
            const SizedBox(height: 20),
            // Elevated Button
            BlocConsumer<HomeScreenBloc, HomeScreenState>(
                listener: (context, state) {
              if (state is GotEmployeeGpsReportState) {
                // _selectedDate = null;
                // setState(() {});
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EmployeeGpsSubmitReport(),
                    ));
              } else if (state is GotEmployeeGpsReportErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            }, builder: (context, state) {
              if (state is GettingEmployeeGpsReportState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return ElevatedButton(
                onPressed: () {
                  if (homeContr.employeeSelectedGpsDate != null) {
                    homeContr.add(GetEmployeeGpsReportEvent());
                  } else {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "Please Select a Date",
                        isSuccess: false);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.primaryColor,
                  minimumSize: const Size(355, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'GPS Report',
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
