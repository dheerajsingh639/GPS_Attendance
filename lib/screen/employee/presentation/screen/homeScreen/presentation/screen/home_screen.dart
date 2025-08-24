import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/data/repository/location_tracker.dart';
import 'package:biometrics/screen/admin/admin_notification/presentation/screen/admin_notification.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/admin_monthly_gps_report.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/login_screen.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/model/get_me_model.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/Profile_photo/profile_photo_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/mark_attendance/mark_attendance_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/apply_leave.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/geofancing_loction.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/daily_reports.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/gps_reports.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/monthly_reports.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/realtime.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/my_leave.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/widget/reports/salary_reports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../../../global/colors.dart';
import '../../../../../../admin/admin_notification/presentation/bloc/admin_notification_bloc.dart';
import '../widget/reports/widgets/ConveyanceFormScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(BuildContext context) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      final base64Image = await _convertImageToBase64(pickedFile);
      context.read<ProfilePhotoBloc>().add(UploadProfilePhoto(base64Image));
    }
  }

  Future<String> _convertImageToBase64(XFile imageFile) async {
    final originalBytes = await imageFile.readAsBytes();

    final compressedBytes = await FlutterImageCompress.compressWithList(
      originalBytes,
      quality: 50,
      minWidth: 500,
      minHeight: 500,
    );

    return base64Encode(compressedBytes);
  }

  String loginName = "";
  String userName = "";
  String? firebasetoken;
  bool notificationsAllowed = false;
  bool snackBarShown = false;
  bool _isTrackingLive = false;
  AppLifecycleState? _lastLifecycleState;
  DateTime? _lastResumedTime;
  Duration _minIntervalBetweenResumes = const Duration(seconds: 5);
  final tracker = LocationTracker.instance;
  late StreamSubscription subscription;
  bool _hasInternet = true;
  bool _previousInternetStatus = true;

  @override
  void initState() {
    super.initState();
    // _initializeFirebaseMessaging();
    LocationTracker.instance
        .startTracking(onLocationUpdate: (loc, aje) {}, onError: (er) {});

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _monitorInternet(context);
    });

    //Old API
    context.read<ProfilePhotoBloc>().add(FetchProfilePhoto());
    context.read<MarkAttendanceBloc>().add(UploadPendingAttendanceEvent());
    _loadPreferences();
    _checkTrackingStatus(); // call once when widget loads
    WidgetsBinding.instance.addObserver(this);
  }

  Future<void> _monitorInternet(BuildContext context) async {
    subscription = InternetConnectionChecker().onStatusChange.listen((status) {
      final hasConnection = status == InternetConnectionStatus.connected;

      // Trigger only when status changes
      if (_previousInternetStatus != hasConnection) {
        setState(() {
          _hasInternet = hasConnection;
        });
      }

      if (hasConnection) {
        // ignore: use_build_context_synchronously
        final bloc = context.read<MarkAttendanceBloc>();
        bloc?.add(UploadPendingAttendanceEvent());
        context.read<ProfilePhotoBloc>().add(FetchProfilePhoto());
      }
      _previousInternetStatus = hasConnection;
    });
  }

  Future<void> _refreshData() async {
    // Trigger BLoC events or any other refresh logic
    context.read<ProfilePhotoBloc>().add(FetchProfilePhoto());
    context.read<MarkAttendanceBloc>().add(UploadPendingAttendanceEvent());
    // Optional: re-check tracking status
    _checkTrackingStatus();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Dashboard refreshed'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green[600],
      ),
    );
  }

  Future<void> _checkTrackingStatus() async {
    Future.delayed(Duration(seconds: 1), () async {
      final shared = await SharedPreferences.getInstance();
      bool isLive = shared.getBool("isGPSTrackingLive") ?? false;
      print("homescreen--$isLive");
      if (!mounted) return;
      setState(() {
        _isTrackingLive = isLive;
      });
    });
  }

  @override
  void dispose() {
    subscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final now = DateTime.now();
    final photoContr =
        BlocProvider.of<ProfilePhotoBloc>(context, listen: false);

    // Track state
    if (_lastLifecycleState == state) return;
    _lastLifecycleState = state;

    if (state == AppLifecycleState.resumed) {
      // Debounce resumed
      if (_lastResumedTime == null ||
          now.difference(_lastResumedTime!) > _minIntervalBetweenResumes) {
        _lastResumedTime = now;
        photoContr.add(SendLocationWithTimerSubEvent());
      } else {
        print("Resumed ignored due to debounce.");
      }
    } else if (state == AppLifecycleState.paused) {
      photoContr.add(SendLocationWithTimerPauseEvent());
    }

    _checkTrackingStatus();
  }

  Future<void> _loadPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      loginName = prefs.getString('loginName') ?? "";
      userName = prefs.getString('userName') ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: appColors.orangeRedHeader,
            ),
            height: 240.h,
          ),
          RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView(
              children: [
                SizedBox(height: 150.h),
                Card(
                  color: Colors.white,
                  margin: EdgeInsets.symmetric(horizontal: 30.w),
                  elevation: 1,
                  child: Padding(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(DateFormat("d MMM, yyyy").format(DateTime.now()),
                            style: GoogleFonts.roboto(
                                fontSize: 25.sp, fontWeight: FontWeight.w600)),
                        Text(DateFormat("hh:mm a").format(DateTime.now()),
                            style: GoogleFonts.inter(
                                fontSize: 25.sp, fontWeight: FontWeight.w600)),
                        BlocBuilder<ProfilePhotoBloc, ProfilePhotoState>(
                          builder: (context, state) {
                            if (state is ProfilePhotoLoaded) {
                              final employeedetails = state.userResponse;

                              return buildProfilePhotoWidget(
                                  context, employeedetails);
                            } else if (state is ProfilePhotoLoading) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            } else if (state is ProfilePhotoError) {
                              final employeedetails = state.userResponse;
                              if (employeedetails != null) {
                                return buildProfilePhotoWidget(
                                    context, employeedetails);
                              }
                              return SizedBox();
                              // return GestureDetector(
                              //   onTap: () {
                              //     print("object");
                              //     // Optional: Retry fetch or show fallback dialog
                              //   },
                              //   child: Container(
                              //     width: 130.w,
                              //     height: 130.w,
                              //     decoration: const BoxDecoration(
                              //         shape: BoxShape.circle),
                              //     child: Center(
                              //         child: Image.asset(
                              //             'assets/clickme new.png')),
                              //   ),
                              // );
                            } else {
                              return const SizedBox.shrink();
                            }
                          },
                        ),
                        SizedBox(height: 10.h),
                        Text("Mark your attendance and start working",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                                fontSize: 15.sp, fontWeight: FontWeight.w700)),
                        SizedBox(height: 5.h),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Text("Reports & Leave Management",
                        style: GoogleFonts.roboto(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w800,
                        )),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10.w),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4, // fix 4 hi rakha
                      crossAxisSpacing: 8.w, // horizontal gap responsive
                      mainAxisSpacing: 12.h, // vertical gap responsive
                      childAspectRatio:
                          0.8, // width/height ratio (adjust if needed)
                    ),
                    itemCount: 8,
                    itemBuilder: (context, index) {
                      switch (index) {
                        case 0:
                          return BlocListener<HomeScreenBloc, HomeScreenState>(
                            listener: (context, state) {
                              if (state is GotEmployeeDailyReportErrorState) {
                                AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false,
                                );
                              } else if (state is GotEmployeeDailyReportState) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const DailyReports()),
                                );
                              }
                            },
                            child: buildCategoryCard(
                              imagePath: 'assets/dailyreport.png',
                              label: 'Daily',
                              onTap: () {
                                homeContr.add(GetEmployeeDailyReportEvent());
                              },
                            ),
                          );

                        case 1:
                          return buildCategoryCard(
                            imagePath: 'assets/monthly-icon.jpg',
                            label: 'Monthly',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const MonthlyReports()),
                              );
                            },
                          );

                        case 2:
                          return buildCategoryCard(
                            imagePath: 'assets/salary.png',
                            label: 'Salary',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const SalaryReportScreen()),
                              );
                            },
                          );

                        case 3:
                          return buildCategoryCard(
                            imagePath: 'assets/gps-location-icon.png',
                            label: 'GPS',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const GPSReportScreen()),
                              );
                            },
                          );

                        case 4:
                          return BlocListener<HomeScreenBloc, HomeScreenState>(
                            listener: (context, state) {
                              if (state is GettingAllLeaveCodeErrorState) {
                                AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false,
                                );
                              }
                            },
                            child: buildCategoryCard(
                              imagePath: 'assets/man-sunbathing.png',
                              label: 'Apply Leave',
                              onTap: () {
                                homeContr.add(GetAllLeaveCodeEvent());
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const ApplyLeaveScreen()),
                                );
                              },
                            ),
                          );

                        case 5:
                          return BlocListener<HomeScreenBloc, HomeScreenState>(
                            listener: (context, state) {
                              if (state is GotEmployeeLeaveRecordErrorState) {
                                AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false,
                                );
                              }
                            },
                            child: buildCategoryCard(
                              imagePath: 'assets/myleave.png',
                              label: 'My Leaves',
                              onTap: () {
                                homeContr.add(GetEmployeeLeaveRecordEvent());
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const MyLeaveScreen()),
                                );
                              },
                            ),
                          );

                        case 6:
                          return buildCategoryCard(
                            imagePath: 'assets/gps-tracking.png',
                            label: 'Tracking',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const AdminMonthlyGpsReport()),
                              );
                            },
                          );

                        case 7:
                          return buildCategoryCard(
                            imagePath: 'assets/Convince_Form.png',
                            label: 'Conveyance',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const ConveyanceFormScreen()),
                              );
                            },
                          );

                        default:
                          return const SizedBox.shrink();
                      }
                    },
                  ),
                )
              ],
            ),
          ),
          BlocConsumer<ProfilePhotoBloc, ProfilePhotoState>(
            listener: (context, state) {
              if (state is ProfilePhotoError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.red,
                    content: Text(' ${state.message} '),
                  ),
                );
              }

              if (state is EmployeeLogoutState) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
                AppConstants.customSnackBar(
                  ctx: context,
                  msg: state.message,
                  isWarning: true,
                  isSuccess: false,
                );
              }

              _checkTrackingStatus();
            },
            builder: (context, state) {
              if (state is ProfilePhotoLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              final profileImage =
                  BlocProvider.of<ProfilePhotoBloc>(context).profile;

              return Positioned(
                top: 30.h, // responsive top padding
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(20.w), // responsive padding
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildProfileAvatar(profileImage),
                          Text(
                            AppConstants.employeeCode ?? "userName",
                            style: TextStyle(
                              fontSize: 18.sp, // responsive font
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              if (_isTrackingLive) _buildTrackingGif(),
                              SizedBox(width: 8.w), // responsive spacing
                              _buildNotificationButton(context),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h), // responsive spacing
                      Row(
                        children: [
                          Text(
                            "Welcome,",
                            style: TextStyle(
                              fontSize: 15.sp, // responsive font
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 5.w), // responsive spacing
                          Expanded( // taaki bada naam overflow na kare
                            child: Text(
                              AppConstants.employeeName ?? "employeName",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis, // dots lag jaayenge
                              style: TextStyle(
                                fontSize: 15.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          context.watch<MarkAttendanceBloc>().isSendFinished
              ? const SizedBox()
              : Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.5),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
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
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12.r),
              color: appColors.orangeShade,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4.r,
                  offset: Offset(2.w, 2.h),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildProfilePhotoWidget(
      BuildContext context, EmployeePhotoResponse employeedetails) {
    return BlocBuilder<ProfilePhotoBloc, ProfilePhotoState>(
      builder: (context, state) {
        if (state is ProfilePhotoLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ProfilePhotoLoaded) {
          final userResponse = state.userResponse;
          return InkWell(
            onTap: () {
              handleClickMarkAttendanceButton(context, userResponse);
            },
            child: Container(
              width: 130.w,
              height: 130.w,
              decoration: BoxDecoration(
                  shape: BoxShape.circle, gradient: appColors.orangeRedHeader),
              child: Center(
                child: Image.asset(
                  'assets/mark.png',
                  height: 100,
                  width: 100,
                ),
              ),
            ),
          );
        } else if (state is ProfilePhotoError) {
          return Column(
            children: [
              const Center(
                child: Text(
                  "This error is due to no Internet connection. However, locations are saved locally and will sync when Internet is available.",
                ),
              ),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return FutureBuilder<EmployeePhotoResponse>(
                        future: EmployeePhotoResponse.getEmptyModelfrom(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const AlertDialog(
                              content: SizedBox(
                                height: 100,
                                child:
                                    Center(child: CircularProgressIndicator()),
                              ),
                            );
                          } else if (snapshot.hasError) {
                            return AlertDialog(
                              title: const Text("Error"),
                              content: Text(
                                  "Something went wrong: ${snapshot.error}"),
                            );
                          } else if (!snapshot.hasData ||
                              snapshot.data == null) {
                            return const AlertDialog(
                              title: Text("Error"),
                              content: Text("No data found."),
                            );
                          } else {
                            return buildProfilePhotoWidget(
                                context, snapshot.data!);
                          }
                        },
                      );
                    },
                  );
                },
                child: Container(
                  width: 130.w,
                  height: 130.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: appColors.orangeRedHeader,
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/mark.png',
                      height: 100,
                      width: 100,
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  void handleClickMarkAttendanceButton(
      BuildContext context, EmployeePhotoResponse employeedetails) {
    final mode = employeedetails.attendanceMode.toLowerCase().trim();
    if (mode == "gps attendance" || mode == "gps attendnace") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CustomScreen()),
      );
    } else if (mode == "geofence attendance") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GeofencingMapScreen(
            areaRadius1: employeedetails.area1,
            lot1: employeedetails.lat1,
            log1: employeedetails.log1,
            areaRadius2: employeedetails.area2,
            lot2: employeedetails.lat2,
            log2: employeedetails.log2,
            areaRadius3: employeedetails.area3,
            lot3: employeedetails.lat3,
            log3: employeedetails.log3,
            areaRadius4: employeedetails.area4,
            lot4: employeedetails.lat4,
            log4: employeedetails.log4,
            areaRadius5: employeedetails.area5,
            lot5: employeedetails.lat5,
            log5: employeedetails.log5,
            isFaceDetection: false,
          ),
        ),
      );
    } else if (mode == "face match") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GeofencingMapScreen(
            areaRadius1: employeedetails.area1,
            lot1: employeedetails.lat1,
            log1: employeedetails.log1,
            areaRadius2: employeedetails.area2,
            lot2: employeedetails.lat2,
            log2: employeedetails.log2,
            areaRadius3: employeedetails.area3,
            lot3: employeedetails.lat3,
            log3: employeedetails.log3,
            areaRadius4: employeedetails.area4,
            lot4: employeedetails.lat4,
            log4: employeedetails.log4,
            areaRadius5: employeedetails.area5,
            lot5: employeedetails.lat5,
            log5: employeedetails.log5,
            isFaceDetection: true,
          ),
        ),
      );
    } else {
      showDialog(
        context: context,
        barrierDismissible: true, // Allows dismissing by tapping outside
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Access Denied'),
            content: Text(
              'You currently do not have the necessary permissions to access Mobile Attendance. '
              'Kindly get in touch with HR or the Admin for support.',
            ),
            actions: <Widget>[
              TextButton(
                child: Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop(); // Dismiss the dialog
                },
              ),
            ],
          );
        },
      );
    }
  }

  Widget _buildProfileAvatar(String profileImage) {
    final hasImage = profileImage.isNotEmpty;

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white,
            backgroundImage:
                hasImage ? MemoryImage(base64Decode(profileImage)) : null,
            child: !hasImage
                ? const Icon(Icons.person, size: 40, color: Colors.grey)
                : null,
          ),
        ),
        Positioned(
          bottom: -1,
          right: -1,
          child: GestureDetector(
            onTap: () => _pickImage(context),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: const Icon(
                Icons.add,
                size: 15,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrackingGif() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22.5),
      child: Container(
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08), // subtle shadow
              blurRadius: 6,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: Colors.black.withOpacity(0.05),
            width: 0.5,
          ),
        ),
        child: Center(
          child: Transform.translate(
            offset: const Offset(-0.5, -3),
            child: Lottie.asset(
              'assets/Location.json',
              fit: BoxFit.contain,
              height: 48,
              width: 48,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context) {
    return Container(
      decoration:
          const BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
      child: Badge.count(
        count: context.watch<AdminNotificationBloc>().unreadNotifications,
        isLabelVisible:
            context.watch<AdminNotificationBloc>().unreadNotifications != 0,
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
    );
  }
}
