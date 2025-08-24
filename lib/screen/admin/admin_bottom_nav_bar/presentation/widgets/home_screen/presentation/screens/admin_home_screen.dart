import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/Manual_punch/presentation/screen/admin_manual_punch.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/bloc/admin_home_screen_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/screens/widgets/admin_home_screen_attedance_card.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/screens/widgets/admin_home_screen_attendance_card_remaing.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/screen/admin_notification.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/screen/admin_report.dart';
import 'package:biometrics/screen/admin/gps_tracker/presentation/screens/gps_tracker.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/screens/leave_screen.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/master_screen.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/employee_master/screens/edit_employee.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../../../../../../../../global/colors.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  @override
  void initState() {
    BlocProvider.of<EmployeeMasterBloc>(context)
        .add(EmployeeMasterGetAllEmployeesEvent());
    final homeContr = BlocProvider.of<AdminHomeScreenBloc>(context);
    homeContr.add(AdminHomeScreenGetEmployeesCountEvent());
    super.initState();
  }

  List<Map<String, IconData>> moreDetailsIcon = [
    {"Master": FontAwesomeIcons.usersGear}, // Best for Admin/Master
    {
      "Leaves": FontAwesomeIcons.personWalkingLuggage,
    },
    {"Report": FontAwesomeIcons.chartColumn},
    {"Manual Punch": FontAwesomeIcons.fingerprint},
    {
      "GPS Tracker": FontAwesomeIcons.locationCrosshairs,
    }
  ];

  Future<void> _onRefresh() async {
    BlocProvider.of<EmployeeMasterBloc>(context)
        .add(EmployeeMasterGetAllEmployeesEvent());

    final homeContr = BlocProvider.of<AdminHomeScreenBloc>(context);
    homeContr.add(AdminHomeScreenGetEmployeesCountEvent());

    // Add any additional refresh logic if needed
    await Future.delayed(const Duration(milliseconds: 500));

    // Show feedback to user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Dashboard refreshed!'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green[600],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20.r),
                bottomRight: Radius.circular(20.r),
              ),
              gradient: appColors.orangeRedHeader,
            ),
            height: 250.h,
          ),
          RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                children: [
                  SizedBox(height: 38.h),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 30.w, vertical: 30),
                    child: Card(
                      color: Colors.white,
                      margin: EdgeInsets.symmetric(horizontal: 30.w),
                      elevation: 1,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 12.h, horizontal: 16.w), // kam padding
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          // card ko content ke hisaab se shrink karega
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat("d MMM, EEEE").format(DateTime.now()),
                              style: GoogleFonts.roboto(
                                fontSize: 20.sp, // thoda chhota text
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: 20.h), // kam spacing
                            ElevatedButton(
                              onPressed: () {
                                BlocProvider.of<EmployeeMasterBloc>(context)
                                    .add(EmployeeMasterClearVariableEvent());

                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) =>
                                      const EmployeeEditScreen(isHome: true),
                                ));
                              },
                              style: ButtonStyle(
                                backgroundColor: const WidgetStatePropertyAll(
                                  appColors.primaryColor,
                                ),
                                minimumSize: WidgetStatePropertyAll(
                                    Size(40.w, 50.h)), // chhoti height
                                fixedSize: WidgetStatePropertyAll(
                                    Size(220.w, 50.h)), // fixed size kam
                                shape: WidgetStatePropertyAll(
                                  ContinuousRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(15.h)),
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.group_add_rounded,
                                    color: Colors.white,
                                    size: 28.h,
                                  ),
                                  SizedBox(width: 8.h),
                                  Text(
                                    "Add Employee",
                                    textScaler: TextScaler.linear(1),
                                    style: GoogleFonts.roboto(
                                      fontSize: 17.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 25.h), // kam spacing
                          ],
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 20.h),
                      child: Text("Attendance Details",
                          style: GoogleFonts.roboto(
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w900,
                          )),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.only(left: 25.h, right: 25.h, top: 15.h),
                    child: AdminHomeScreenAttedanceCard(),
                  ),
                  SizedBox(height: 20.h,),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 20.h),
                      child: Text("More Details",
                          style: GoogleFonts.roboto(
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w900,
                          )),
                    ),
                  ),
                  // SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.only(left: 10.w,right: 10.w,bottom: 10.w),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        double minCardWidth = 80.w;
                        int crossAxisCount =
                            (constraints.maxWidth / minCardWidth)
                                .floor()
                                .clamp(2, 4);

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 5,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            childAspectRatio: 0.75, // width/height balance
                          ),
                          itemBuilder: (context, index) {
                            final items = [
                              {
                                "image": "assets/master.png",
                                "label": "Master",
                                "screen": GridViewScreen(),
                              },
                              {
                                "image": "assets/myleave.png",
                                "label": "Leave",
                                "screen": LeaveScreen(),
                              },
                              {
                                "image": "assets/reports.png",
                                "label": "Report",
                                "screen": AdminReport(),
                              },
                              {
                                "image": "assets/manual-punch.png",
                                "label": "Manual Punch",
                                "screen": AdminManualPunch(),
                              },
                              {
                                "image": "assets/gps-tracking.png",
                                "label": "GPS Tracker",
                                "screen": GpsTracker(),
                              },
                            ];

                            return buildCategoryCard(
                              imagePath: items[index]["image"] as String,
                              label: items[index]["label"] as String,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        items[index]["screen"] as Widget,
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                  // Transform.translate(
                  //   offset: Offset(0, 9),
                  //   child: SizedBox(
                  //     width: double.infinity, // Full width
                  //     child: Divider(
                  //       color: Colors.black,
                  //       thickness: 1,
                  //     ),
                  //   ),
                  // ),

                  Transform.translate(
                      offset: Offset(0, -10),
                      child: AdminHomeScreenAttendanceCardRemaining()),
                ],
              )),
          Positioned(
            top: 35.h,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 10.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Welcome,",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900),
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              Text(
                                AppConstants.employeeName ?? "employeName",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900),
                              ),
                            ],
                          ),
                          // Text(
                          //   "Address of Admin",
                          //   style:
                          //       TextStyle(fontSize: 10.sp, color: Colors.white),
                          // ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    decoration: const BoxDecoration(
                        color: Colors.black26, shape: BoxShape.circle),
                    child: Badge.count(
                      count: context
                          .watch<AdminNotificationBloc>()
                          .unreadNotifications,
                      isLabelVisible: context
                              .watch<AdminNotificationBloc>()
                              .unreadNotifications !=
                          0,
                      child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const AdminNotification(
                                isFromHome: true,
                              ),
                            ));
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.black26,
                              shape: BoxShape.circle,
                            ),
                            child: Lottie.asset(
                              'assets/Notificationbell.json',
                              width: 40,
                              height: 40,
                              repeat: true,
                              animate: true,
                            ),
                          )),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategoryCard({
    required String imagePath,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60.w, // responsive width
            height: 60.h, // responsive height
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12.r), // responsive radius
              color: appColors.orangeShade,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4.r, // responsive shadow blur
                  offset: Offset(2.w, 2.h), // responsive shadow offset
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(8.w), // responsive padding
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
          ),
          SizedBox(height: 6.h), // responsive spacing
          Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
