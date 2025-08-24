import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/bloc/employee_attendance_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/bloc/employee_attendance_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/bloc/employee_attendance_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../main_bottom.dart';

class AttendanceCalendar extends StatelessWidget {
  const AttendanceCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    final attendanceCont = BlocProvider.of<EmployeeAttendanceBloc>(context);
    attendanceCont.add(EmployeeAttendanceGetEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Attendance",
          textScaler: const TextScaler.linear(1),
          style: GoogleFonts.roboto(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => BottomNavBar()),
            );
          },
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: appColors.orangeRed,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Column(
        children: [
          const Divider(),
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
                    attendanceCont.add(EmployeeAttendanceMonthDecrementEvent());
                  },
                ),
                BlocBuilder<EmployeeAttendanceBloc, EmployeeAttendanceState>(
                  builder: (context, state) {
                    return Text(
                      attendanceCont.month,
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
                    attendanceCont.add(EmployeeAttendanceMonthIncrementEvent());
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child:
                BlocConsumer<EmployeeAttendanceBloc, EmployeeAttendanceState>(
              listener: (context, state) {
                if (state is EmployeeAttendanceGotErrorstate) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                }
              },
              builder: (context, state) {
                if (state is EmployeeAttendanceGettingstate) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return attendanceCont.attendanceList.isNotEmpty
                    ? SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.0.h),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: ConstrainedBox(
                              // Ensure DataTable takes available width
                              constraints: BoxConstraints(
                                minWidth: MediaQuery.of(context).size.width,
                              ),
                              child: DataTable(
                                  columnSpacing: 10.h,
                                  horizontalMargin: 8.w,
                                  headingTextStyle: GoogleFonts.roboto(
                                      height: 1,
                                      fontSize: 12.5.sp,
                                      fontWeight: FontWeight.w700),
                                  border: TableBorder.all(color: Colors.grey),
                                  columns: const [
                                    DataColumn(
                                      label: Expanded(
                                        child: Text(
                                          "Date",
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                    DataColumn(
                                      label: Expanded(
                                        child: Text(
                                          "In",
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                    DataColumn(
                                      label: Expanded(
                                          child: Text(
                                        "Out",
                                        textAlign: TextAlign.center,
                                      )),
                                    ),
                                    DataColumn(
                                      label: Expanded(
                                        child: Center(
                                            child: Text(
                                          "Working \nHrs",
                                          textAlign: TextAlign.center,
                                        )),
                                      ),
                                    ),
                                    DataColumn(
                                      label: Expanded(
                                          child: Text(
                                        "Status",
                                        textAlign: TextAlign.center,
                                      )),
                                    ),
                                  ],
                                  rows: List.generate(
                                      attendanceCont.attendanceList.length,
                                      (index) {
                                    final data =
                                        attendanceCont.attendanceList[index];

                                    return DataRow(cells: [
                                      DataCell(Center(
                                        child: Text(
                                          data.date,
                                          style: GoogleFonts.roboto(
                                              fontSize: 11.sp),
                                        ),
                                      )),
                                      DataCell(Center(
                                          child: Text(data.inTime,
                                              style: GoogleFonts.roboto(
                                                  fontSize: 11.sp)))),
                                      DataCell(Center(
                                          child: Text(data.outTime,
                                              style: GoogleFonts.roboto(
                                                  fontSize: 11.sp)))),
                                      DataCell(Center(
                                          child: Text("${data.workingHours} ",
                                              style: GoogleFonts.roboto(
                                                  fontSize: 11.sp)))),
                                      DataCell(Center(
                                          child: Text(data.status,
                                              style: GoogleFonts.roboto(
                                                  fontSize: 11.sp)))),
                                    ]);
                                  })),
                            ),
                          ),
                        ),
                      )
                    : const Center(child: Text(" No data"));
              },
            ),
          ),
        ],
      ),
    );
  }
// Widget _buildAttendanceRow(String date, String clockIn, String clockOut,
//     Color clockInColor, Color clockOutColor,
//     {bool isWeekend = false}) {
//   if (isWeekend) {
//     return Container(
//       color: Colors.grey.shade200,
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(date, style: const TextStyle(color: Colors.grey)),
//             const Text("Weekend", style: TextStyle(color: Colors.grey)),
//             const Text("", style: TextStyle(color: Colors.grey)),
//             const Text("", style: TextStyle(color: Colors.grey)),
//           ],
//         ),
//       ),
//     );
//   }

//   DateFormat format = DateFormat("HH:mm"); // 24-hour format
//   DateTime start = format.parse(clockIn);
//   DateTime end = format.parse(clockOut);

//   // Handle cases where the end time is on the next day
//   if (end.isBefore(start)) {
//     end = end.add(const Duration(days: 1));
//   }

//   // Calculate the difference using Duration
//   Duration difference = end.difference(start);

//   // Format the difference into HH:mm
//   String formattedDifference =
//       '${difference.inHours.toString().padLeft(2, '0')}:${(difference.inMinutes % 60).toString().padLeft(2, '0')}';

//   return Column(
//     children: [
//       Container(
//         color: Colors.white,
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(date),
//               Text(clockIn, style: TextStyle(color: clockInColor)),
//               Text(clockOut, style: TextStyle(color: clockOutColor)),
//               Text(
//                   "$formattedDifference Hrs"), // This could be calculated dynamically
//             ],
//           ),
//         ),
//       ),
//       const Divider(),
//     ],
//   );
// }
}
