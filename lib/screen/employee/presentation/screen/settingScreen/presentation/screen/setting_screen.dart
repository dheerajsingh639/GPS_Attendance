import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/bloc/admin_settings_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_change_password/presentation/screen/admin_change_password.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_help_support/presentation/screens/admin_help_and_support.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/login_screen.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/Profile_photo/profile_photo_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../global/colors.dart';
import '../../../../../../../global/constants.dart';
import '../../../../../main_bottom.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isTrackingLive = false;
  String version = '';

  @override
  void initState() {
    super.initState();
    _checkTrackingStatus();
    _initPackageInfo();
  }

  Future<void> _checkTrackingStatus() async {
    final shared = await SharedPreferences.getInstance();
    bool isLive = shared.getBool("isGPSTrackingLive") ?? false;
    setState(() {
      isTrackingLive = isLive;
    });
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      version = '${info.version}+${info.buildNumber}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    String currentDate = '16-07-2025';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Settings",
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

      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: screenHeight * 0.02,
          horizontal: screenWidth * 0.04,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight * 0.02),
            SettingCard(
              imagePath: 'assets/lock.png',
              text: 'Change Password',
              fontSize: screenWidth * 0.04,
              iconSize: screenWidth * 0.09,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const AdminChangePassword()),
                );
              },
            ),
            SettingCard(
              imagePath: 'assets/help & support.png',
              text: 'Help / Support',
              fontSize: screenWidth * 0.04,
              iconSize: screenWidth * 0.09,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const AdminHelpAndSupport()),
                );
              },
            ),
            SettingCard(
              imagePath: 'assets/privacy-policy.png',
              text: 'Privacy Policy',
              fontSize: screenWidth * 0.04,
              iconSize: screenWidth * 0.09,
              onTap: () {
                BlocProvider.of<AdminSettingsBloc>(context)
                    .add(AdminSettingsContactByPrivacyClickedEvent());
              },
            ),
            SettingCard(
              imagePath: 'assets/logout.png',
              text: 'Logout',
              fontSize: screenWidth * 0.04,
              iconSize: screenWidth * 0.09,
              onTap: () async {
                BlocProvider.of<ProfilePhotoBloc>(context)
                    .add(StopLocationWithTimerEvent());
                BlocProvider.of<AdminSettingsBloc>(context)
                    .add(AdminSettingsLogoutClickedEvent());
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
            const Spacer(),
            Text(
              'App Version: 1.1.2 $currentDate',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15.sp, // responsive font
                color: appColors.primaryColor,
              ),
              maxLines: 1, // line break na ho
              overflow: TextOverflow.ellipsis, // agar space kam ho toh ...
              textAlign: TextAlign.center, // center aligned
            ),
            SizedBox(height: screenHeight * 0.01),
          ],
        ),
      ),
    );
  }
}

class SettingCard extends StatelessWidget {
  final String imagePath;
  final String text;
  final VoidCallback onTap;
  final double fontSize;
  final double iconSize;

  const SettingCard({
    Key? key,
    required this.imagePath,
    required this.text,
    required this.onTap,
    required this.fontSize,
    required this.iconSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.015),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12, width: 1),
        borderRadius: BorderRadius.circular(screenWidth * 0.025),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Image.asset(
          imagePath,
          width: iconSize,
          height: iconSize,
          fit: BoxFit.contain,
        ),
        title: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}
