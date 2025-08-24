import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../attendanceScreen/presenation/screen/attendance_screen.dart';

class MonthlySubmitReports extends StatelessWidget {
  const MonthlySubmitReports({super.key});

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text('Monthly Report',
            style: TextStyle(fontSize: 20, color: Colors.black)),
        elevation: 0,
        centerTitle: true,
      ),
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
                      homeContr.add(EmployeeMonthlyReportMonthDecrementEvent());
                    },
                  ),
                  BlocBuilder<HomeScreenBloc, HomeScreenState>(
                    builder: (context, state) {
                      return Text(
                        homeContr.employeeMonthlyReportSelectedMonth!,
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
                      homeContr.add(EmployeeMonthlyReportMonthIncrementEvent());
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 40, color: Colors.black38),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
                builder: (context, state) {
                  if (state is LoadingEmployeeMonthlyReportState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  final data = homeContr.employeeMonthlyReportModel;
                  return data != null
                      ? Padding(
                          padding: EdgeInsets.all(7.h),
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 10.h, vertical: 10.h),
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(05)),
                                border: Border.all(color: Colors.grey)),
                            child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 16.h),
                                child: Row(
                                    children: [
                                  Expanded(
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
                                                  " : ${data.outTime.toString()}",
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
                                              child: Text(" : ${data.inTime}",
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
                                              child: Text("Paid days",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                            ),
                                            Expanded(
                                              child: Text(
                                                  " : ${data.hoursWorked.isNotEmpty ? "${data.hoursWorked} " : ""} ",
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
                                              child: Text("Leave-WO-HLD",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                            ),
                                            Expanded(
                                              child: Text(" : ${data.status}",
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
                                        // Container(
                                        //   child: Padding(
                                        //     padding: EdgeInsets.all(8.h),
                                        //     child: Row(
                                        //       mainAxisAlignment:
                                        //           MainAxisAlignment.start,
                                        //       children: [
                                        //         Text(
                                        //           "Emp ID & Name ",
                                        //           style: GoogleFonts.roboto(
                                        //               fontSize: 16.sp),
                                        //         ),
                                        //         SizedBox(
                                        //           width: 20.w,
                                        //         ),
                                        //         Text(
                                        //             ":  ${data.employeeCode}, ${data.employeeName}",
                                        //             style: GoogleFonts.roboto(
                                        //                 fontSize: 16.sp))
                                        //       ],
                                        //     ),
                                        //   ),
                                        // ),
                                        // const Divider(
                                        //   color: Colors.black,
                                        // ),
                                        // Container(
                                        //   child: Padding(
                                        //     padding: EdgeInsets.all(8.h),
                                        //     child: Row(
                                        //       mainAxisAlignment:
                                        //           MainAxisAlignment.start,
                                        //       children: [
                                        //         Text(
                                        //           "present/Absent",
                                        //           style: GoogleFonts.roboto(
                                        //               fontSize: 16.sp),
                                        //         ),
                                        //         SizedBox(
                                        //           width: 25.w,
                                        //         ),
                                        //         Text(
                                        //             ":  ${data.inTime}, ${data.outTime}",
                                        //             style: GoogleFonts.roboto(
                                        //                 fontSize: 16.sp))
                                        //       ],
                                        //     ),
                                        //   ),
                                        // ),
                                        // const Divider(
                                        //   color: Colors.black,
                                        // ),
                                        // Container(
                                        //   child: Padding(
                                        //     padding: EdgeInsets.all(8.h),
                                        //     child: Row(
                                        //       mainAxisAlignment:
                                        //           MainAxisAlignment.start,
                                        //       children: [
                                        //         Text(
                                        //           "Paid days ",
                                        //           style: GoogleFonts.roboto(
                                        //               fontSize: 16.sp),
                                        //         ),
                                        //         SizedBox(
                                        //           width: 63.w,
                                        //         ),
                                        //         Text(
                                        //             data.hoursWorked != null
                                        //                 ? ":  ${data.hoursWorked}"
                                        //                 : "No Data",
                                        //             style: GoogleFonts.roboto(
                                        //                 fontSize: 16.sp))
                                        //       ],
                                        //     ),
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => AttendanceCalendar(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "View Details",
                                      style: GoogleFonts.roboto(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        color: appColors.primaryColor,
                                        decoration: TextDecoration.underline, // Makes it look like a link
                                      ),
                                    ),
                                  ),
                                ])),
                          ))

                      // return homeContr.employeeMonthlyReportModel != null
                      //     ? DataTable(
                      //         border: TableBorder.all(color: Colors.black),
                      //         columns: const [
                      //           DataColumn(label: Text('Employee Code')),
                      //           DataColumn(label: Text('Employee Name')),
                      //           DataColumn(label: Text('in')),
                      //           DataColumn(label: Text('Out')),
                      //           DataColumn(label: Text('Status')),
                      //           DataColumn(label: Text('Hours Worked')),
                      //         ],
                      //         rows: [
                      //           DataRow(cells: [
                      //             DataCell(Text(homeContr
                      //                 .employeeMonthlyReportModel!
                      //                 .employeeCode)),
                      //             DataCell(Text(homeContr
                      //                 .employeeMonthlyReportModel!
                      //                 .employeeName)),
                      //             DataCell(Text(homeContr
                      //                 .employeeMonthlyReportModel!.inTime)),
                      //             DataCell(Text(homeContr
                      //                 .employeeMonthlyReportModel!.outTime)),
                      //             DataCell(Text(homeContr
                      //                 .employeeMonthlyReportModel!.status)),
                      //             DataCell(Text(homeContr
                      //                 .employeeMonthlyReportModel!
                      //                 .hoursWorked)),
                      //           ]),
                      //         ],
                      //       )
                      : const Text("No data");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
