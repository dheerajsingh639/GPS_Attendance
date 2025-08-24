import 'dart:async';
import 'package:biometrics/screen/admin/Manual_punch/presentation/bloc/admin_manual_punch_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/bloc/admin_aadhaar_verification_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/bloc/admin_access_control_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/bloc/admin_data_management_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/presentation/bloc/admin_remote_enroll_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/bloc/admin_settings_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/bloc/admin_team_attendance_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/bloc/admin_home_screen_bloc.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/bloc/admin_gps_punch_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/gps_tracker/presentation/bloc/admin_gps_tracker_bloc.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/bloc/admin_leave_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/machine_master/machine_master_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/attendanceScreen/presenation/bloc/employee_attendance_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/Profile_photo/profile_photo_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/face_match_image/face_match_image_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_bloc.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/bloc/login_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/bloc/admin_salary_report_bloc.dart';
import 'package:biometrics/screen/authentication/singup_screen/presentation/bloc/signup_bloc.dart';
import 'package:biometrics/screen/authentication/splash_screen/splash_screen.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/mark_attendance/mark_attendance_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation early if needed
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StreamSubscription subscription;
  bool _hasInternet = true;
  bool _previousInternetStatus = true;

  @override
  void initState() {
    super.initState();
    _monitorInternet();
  }

  void _monitorInternet() {
    subscription = InternetConnectionChecker().onStatusChange.listen((status) {
      final hasConnection = status == InternetConnectionStatus.connected;

      // Trigger only when status changes
      if (_previousInternetStatus != hasConnection) {
        setState(() {
          _hasInternet = hasConnection;
        });
      }
      _previousInternetStatus = hasConnection;
    });
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => LoginBloc()),
              BlocProvider(create: (_) => SignupBloc()),
              BlocProvider(create: (_) => HomeScreenBloc()),
              BlocProvider(create: (_) => EmployeeAttendanceBloc()),
              BlocProvider(create: (_) => MarkAttendanceBloc()),
              BlocProvider(create: (_) => AdminMonthlyReportBloc()),
              BlocProvider(create: (_) => AdminSalaryReportBloc()),
              BlocProvider(create: (_) => AdminGpsReportBloc()),
              BlocProvider(create: (_) => ProfilePhotoBloc()),
              // ..add(FetchProfilePhoto())),
              BlocProvider(
                create: (_) => FaceMatchBloc(),
              ),
              // ..add(FetchFaceMatchPhoto())),
              BlocProvider(create: (_) => BranchMasterBloc()),
              BlocProvider(create: (_) => EmployeeMasterBloc()),
              BlocProvider(create: (_) => ShiftMasterBloc()),
              BlocProvider(create: (_) => LeaveMasterBloc()),
              BlocProvider(create: (_) => OfficeTimePolicyBloc()),
              BlocProvider(create: (_) => AdminGpsPunchBloc()),
              BlocProvider(create: (_) => AdminTeamAttendanceBloc()),
              BlocProvider(create: (_) => AdminManualPunchBloc()),
              BlocProvider(create: (_) => MachineMasterBloc()),
              BlocProvider(create: (_) => AdminHomeScreenBloc()),
              BlocProvider(create: (_) => AdminLeaveBloc()),
              BlocProvider(create: (_) => AdminSettingsBloc()),
              BlocProvider(create: (_) => AdminDailyReportsBloc()),
              BlocProvider(create: (_) => AdminGpsTrackerBloc()),
              BlocProvider(create: (_) => AdminPhotoEnrollBloc()),
              BlocProvider(create: (_) => AdminRemoteEnrollBloc()),
              BlocProvider(create: (_) => AdminDataManagementBloc()),
              BlocProvider(create: (_) => AdminNotificationBloc()),
              BlocProvider(create: (_) => AdminAccessControlReportBloc()),
              BlocProvider(create: (_) => AdminAadhaarVerificationBloc()),
              BlocProvider(create: (_) => AdminMonthlyGpsReportBloc()),
            ],
            child: MaterialApp(
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              builder: (context, child) {
                final mediaQuery = MediaQuery.of(context);
                return Column(
                  children: [
                    /// 👇 Shown above everything
                    if (!_hasInternet)
                      Material(
                        color: Colors.red,
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 10.h, // responsive vertical padding
                          ),
                          child: Center(
                            child: Transform.translate(
                              offset: Offset(0, 15.h),
                              child: Text(
                                "No Internet Connection",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16, // responsive text
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    Expanded(
                      child: child ?? const SizedBox(),
                    ),
                  ],
                );
              },
              home: const SplashScreen(),
            ),
          );
        });
  }
}

// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     await BackgroundTracking.instance.startTracking();
//     return Future.value(true);
//   });
