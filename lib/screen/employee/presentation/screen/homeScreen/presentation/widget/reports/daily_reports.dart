import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class DailyReports extends StatefulWidget {
  const DailyReports({super.key});

  @override
  _DailyReportsState createState() => _DailyReportsState();
}

class _DailyReportsState extends State<DailyReports> {
  String _filter = 'Present';
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    Widget changeHeaderAppearanceExample() {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: EasyInfiniteDateTimeLine(
          firstDate: DateTime.now().subtract(const Duration(days: 6)),
          lastDate: DateTime.now(),
          focusDate: selectedDate,
          onDateChange: (newSelectedDate) {
            setState(() {
              selectedDate = newSelectedDate;
            });

            if (_filter == "Present") {
              homeContr.add(GetEmployeeDailyPresentReportWithDateEvent(
                  date: selectedDate));
            } else if (_filter == "Absent") {
              homeContr.add(GetEmployeeDailyAbsentReportWithDateEvent(
                  date: selectedDate));
            } else if (_filter == "Attendance") {
              homeContr.add(GetEmployeeDailyAttendanceReportWithDateEvent(
                  date: selectedDate));
            }
          },
          activeColor: appColors.primaryColor,
          dayProps: EasyDayProps(
            height: 55.0,   // 🔹 Pehle 60 tha
            width: 55.0,    // 🔹 Pehle 60 tha
            dayStructure: DayStructure.dayNumDayStr,
            inactiveDayStyle: DayStyle(
              borderRadius: 15.0,
              dayNumStyle: const TextStyle(
                fontSize: 14.0,   // 🔹 Pehle 18 tha
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              dayStrStyle: const TextStyle(
                fontSize: 10.0,   // 🔹 Pehle 12 tha
                color: Colors.grey,
              ),
            ),
            activeDayStyle: DayStyle(
              borderRadius: 15.0,
              dayNumStyle: const TextStyle(
                color: Colors.white,
                fontSize: 14.0,   // 🔹 Pehle 18 tha
                fontWeight: FontWeight.bold,
              ),
              dayStrStyle: const TextStyle(
                color: Colors.white70,
                fontSize: 10.0,   // 🔹 Pehle 12 tha
              ),
              decoration: BoxDecoration(
                color: appColors.primaryColor,
                borderRadius: BorderRadius.circular(15.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          timeLineProps: const EasyTimeLineProps(
            hPadding: 12.0,   // 🔹 Thoda kam kiya
            separatorPadding: 6.0,
          ),
        ),
      );
    }

    // final contr = BlocProvider.of<EmployeeDailyReportBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Daily Reports"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Divider(),
            changeHeaderAppearanceExample(), // Date selector
            const Divider(),
            Container(
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(40.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildTabButton('Present', _filter == 'Present', () {
                    setState(() {
                      _filter = 'Present';
                    });
                    homeContr.add(GetEmployeeDailyPresentReportWithDateEvent(
                        date: selectedDate));
                  }),
                  _buildTabButton('Absent', _filter == 'Absent', () {
                    setState(() {
                      _filter = 'Absent';
                      homeContr.add(GetEmployeeDailyAbsentReportWithDateEvent(
                          date: selectedDate));
                    });
                  }),
                  _buildTabButton('Attendance', _filter == 'Attendance', () {
                    setState(() {
                      _filter = 'Attendance';
                    });
                    homeContr.add(GetEmployeeDailyAttendanceReportWithDateEvent(
                        date: selectedDate));
                  }),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
                builder: (context, state) {
                  final data = homeContr.employeeDailyReportsModel;
                  return data != null
                      ? Padding(
                    padding: EdgeInsets.all(12.h), // 🔹 Pehle 8.h tha
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h), // 🔹 Thoda aur space
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.grey.withOpacity(0.7)),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 18.h), // 🔹 Padding increase
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 18.h), // 🔹 Thoda zyada spacing

                            /// Emp Code
                            Row(
                              children: [
                                SizedBox(
                                  width: 110.w, // 🔹 Width thoda bada
                                  child: Text(
                                    "Emp Code",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp, // 🔹 Font thoda bada
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    " : ${data.employeeCode}",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10.h), // 🔹 Row gap increase

                            /// Emp Name
                            Row(
                              children: [
                                SizedBox(
                                  width: 110.w,
                                  child: Text(
                                    "Emp Name",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    " : ${data.employeeName}",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10.h),

                            /// Check In
                            Row(
                              children: [
                                SizedBox(
                                  width: 110.w,
                                  child: Text(
                                    "Check In",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    " : ${data.inTime.toString()}",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10.h),

                            /// Check Out
                            Row(
                              children: [
                                SizedBox(
                                  width: 110.w,
                                  child: Text(
                                    "Check Out",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    " : ${data.outTime}",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10.h),

                            /// Hours Worked
                            Row(
                              children: [
                                SizedBox(
                                  width: 110.w,
                                  child: Text(
                                    "Hours Worked",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    " : ${data.hoursWorks != null && data.hoursWorks!.isNotEmpty ? "${data.hoursWorks} Hours" : ""}",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 10.h),

                            /// Status
                            Row(
                              children: [
                                SizedBox(
                                  width: 110.w,
                                  child: Text(
                                    "Status",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    " : ${data.status ?? ""}",
                                    style: GoogleFonts.roboto(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 15.h), // 🔹 Bottom padding increase
                          ],
                        ),
                      ),
                    ),
                  )

                  : const Text("No data");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(
      String label, bool isSelected, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 115.w,
        height: 35.h,
        decoration: BoxDecoration(
          color: isSelected ? appColors.primaryColor : Colors.grey[300],
          borderRadius: BorderRadius.circular(30.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 20.w),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

// Widget _changeHeaderAppearanceExample() {
//   return Padding(
//     padding: const EdgeInsets.all(8.0),
//     child: EasyInfiniteDateTimeLine(
//       firstDate: DateTime.now().subtract(const Duration(days: 30)),
//       onDateChange: (newSelectedDate) {
//         setState(() {
//           selectedDate = newSelectedDate; // Update selected date

//         });
//       },
//       focusDate: selectedDate,
//       lastDate: DateTime.now(),

//       // headerProps: const EasyHeaderProps(
//       //   monthPickerType: MonthPickerType.switcher,
//       //   dateFormatter: DateFormatter.custom(DateFormat.YEAR_ABBR_MONTH),
//       //   selectedDateStyle: TextStyle(
//       //       color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
//       //   monthStyle: TextStyle(
//       //     color: Colors.white,
//       //     fontSize: 28,
//       //     fontWeight: FontWeight.bold,
//       //   ),
//       // ),
//       activeColor: appColors.primaryColor,
//       dayProps: const EasyDayProps(
//         height: 56.0,
//         width: 56.0,
//         dayStructure: DayStructure.dayNumDayStr,
//         inactiveDayStyle: DayStyle(
//           borderRadius: 48.0,
//           dayNumStyle: TextStyle(
//             fontSize: 18.0,
//           ),
//         ),
//         activeDayStyle: DayStyle(
//           dayNumStyle: TextStyle(
//             color: Colors.white,
//             fontSize: 18.0,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       timeLineProps: const EasyTimeLineProps(
//         hPadding: 10.0,
//       ),
//     ),
//   );
// }
}
