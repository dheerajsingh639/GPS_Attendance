import 'dart:async';
import 'package:biometrics/firebase_options.dart';
import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_notification/data/repository/db_functions/admin_notification_db_functions.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import 'package:biometrics/screen/employee/main_bottom.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/login_screen.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/screens/admin_bottom_nav_bar.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/db_functions/employee_db_functions.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    initializeApp();
  }

  Future<void> initializeApp() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(handleBackGroundMessage);

    await AdminNotificationDbFunctions.initiliaseDb();
    await EmployeeDbFunctions.initiliaseDb();
    await AppConstants.getEmployeeSharedPreferences();

    Future.delayed(Duration(seconds: 3), () async {
      if (AppConstants.employeeLoginName == null ||
          AppConstants.employeeLoginName!.isEmpty) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      } else {
        if (AppConstants.userType == "Admin") {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const AdminBottomNavBar()),
          );
        } else {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => BottomNavBar()),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.orangeShade,
        body: Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: MediaQuery.of(context).size.height / 1.9,
            decoration: const BoxDecoration(
              color: appColors.primaryColor,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.elliptical(200, 80),
                  bottomRight: Radius.elliptical(200, 80)),
              // borderRadius: BorderRadius.only(
              //     bottomLeft: Radius.circular(100),
              //     bottomRight: Radius.circular(100)),
            ),
            child: Column(
              children: [
                SizedBox(height: 110.h),
                Center(
                  child: Image.asset(
                    assetsImage().logo,
                    height: 100.h,
                    width: 250.w,
                  ),
                ),
                SizedBox(height: 30.h),
                Center(
                  child: Image.asset(
                    assetsImage().whiteCloudIcon,
                    height: 100.h,
                    width: 250.w,
                  ),
                ),
              ],
            ),
          ),
          Text(
            "Attendance & Payroll System",
            style: GoogleFonts.roboto(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
                color: appColors.primaryColor),
          ),
        ],
      ),
    ));
  }
}
