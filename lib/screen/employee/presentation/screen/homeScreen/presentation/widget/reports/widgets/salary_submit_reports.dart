import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SalarySubmitReports extends StatelessWidget {
  const SalarySubmitReports({super.key});

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: 'Salary Report'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Date Navigation and Display
            const Divider(height: 40, color: Colors.black38),

            Container(
              padding: const EdgeInsets.all(12.0),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios_new,
                        color: Colors.black.withOpacity(0.3)),
                    onPressed: () {
                      homeContr.add(EmployeeMonthlySalaryMonthDecrementEvent());
                    },
                  ),
                  BlocBuilder<HomeScreenBloc, HomeScreenState>(
                    builder: (context, state) {
                      return Text(
                        homeContr.employeeSalarySelectedMonth!,
                        style: const TextStyle(
                            fontSize: 18,
                            color: appColors.primaryColor,
                            fontWeight: FontWeight.bold),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.arrow_forward_ios,
                        color: Colors.black.withOpacity(0.3)),
                    onPressed: () {
                      homeContr.add(EmployeeMonthlySalaryMonthIncrementEvent());
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 40, color: Colors.black38),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                // height: 300.h, // You can adjust this height as needed
                child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
                  builder: (context, state) {
                    if (state is LoadingEmployeeMonthlySalaryState) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    final data = homeContr.employeeMonthlySalaryReportModel;
                    return data != null
                        ? Padding(
                            padding: EdgeInsets.all(8.h),
                            child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 10.h),
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(05)),
                                    border: Border.all(color: Colors.grey)),
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.h),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 15.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: 100.w,
                                            child: Text("Emp Code",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Expanded(
                                            child: Text(
                                                " : ${data.employeeCode}",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w700,
                                                )),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 100.w,
                                            child: Text("Emp Name",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Expanded(
                                              child: Text(
                                            " : ${data.employeeName}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          )),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 100.w,
                                            child: Text("Absent",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Expanded(
                                            child: Text(
                                                " : ${data.absent.toString()}",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w700,
                                                )),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 100.w,
                                            child: Text("Present",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Expanded(
                                            child: Text(" : ${data.present}",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w700,
                                                )),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 100.w,
                                            child: Text("Salary",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Expanded(
                                            child: Text(" : ${data.salary} ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w700,
                                                )),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                    ],
                                  ),
                                )),
                          )
                        : const Text("No data");
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
