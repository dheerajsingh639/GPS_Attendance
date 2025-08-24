import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/bloc/admin_home_screen_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screen/admin/admin_bottom_nav_bar/presentation/screens/admin_bottom_nav_bar.dart';

class AppConstants {
  static String? employeeLoginName;
  static String? employeeCode;
  static String? userType;
  static String? password;
  static String? domain;
  static String? employeeName;
  static bool? isNotificationSended;

  static bool? isDomain;

  static Future<void> getEmployeeSharedPreferences() async {
    final shared = await SharedPreferences.getInstance();
    employeeLoginName = shared.getString("loginName");
    employeeCode = shared.getString("userName");
    userType = shared.getString('userType');
    employeeName = shared.getString('employeName');
    password = shared.getString('password');
    domain = shared.getString('domain');
    isDomain = shared.getBool('isDomain');
    isNotificationSended = shared.getBool('Checked');
    // log(employeeLoginName.toString());
    // log("domain = $domain");
    // log(isDomain.toString());
    print("-----${employeeName}");
    setBaseUrl(userType != "Emp");
  }

  static Future<void> setEmployeeSharedPreferencesLogout() async {
    final shared = await SharedPreferences.getInstance();
    shared.setString("loginName", "");
    shared.setString("userName", "");
    shared.setString("employeName", "");
    shared.setString('userType', "");
    shared.setString('checkInTime', "");
    shared.setString('checkOutTime', "");
    shared.setString('workingHours', "");
    shared.setString('image', "");
    shared.setString('password', "");
    shared.setString('domainImage', "");
    shared.setBool('isDomain', false);
    shared.setBool('Checked', false);
    await getEmployeeSharedPreferences();
  }

  static customSnackBar(
      {required BuildContext ctx,
      required String msg,
      bool? isWarning,
      required bool isSuccess}) {
    return ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 2000),
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isWarning != null
            ? Colors.black
            : isSuccess
                ? Colors.green
                : Colors.red,
      ),
    );
  }

  static AppBar customAppBar(
      {required BuildContext ctx,
      required String title,
      VoidCallback? onPressed,
      List<Widget>? actions,
      bool isToHome = false,
      bool isBackNeeded = true}) {
    return AppBar(
      surfaceTintColor: Colors.white,
      title: Text(
        title,
        textScaler: const TextScaler.linear(1),
        style: GoogleFonts.roboto(
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      // transparent so gradient shows
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: appColors.orangeRed, // your LinearGradient
        ),
      ),
      leading: isBackNeeded
          ? IconButton(
              onPressed: onPressed ??
                  () {
                    Navigator.of(ctx).pop();
                    if (isToHome) {
                      final homeContr =
                          BlocProvider.of<AdminHomeScreenBloc>(ctx);
                      homeContr.add(AdminHomeScreenGetEmployeesCountEvent());
                    }
                  },
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: 23.h,
                color: Colors.white,
              ),
            )
          : const SizedBox(),
      actions: actions,
    );
  }

  static AppBar bottomAppBar({
    required BuildContext ctx,
    required String title,
    List<Widget>? actions,
  }) {
    return AppBar(
      title: Text(
        title,
        textScaler: const TextScaler.linear(1),
        style: GoogleFonts.roboto(
          fontSize: 15.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: appColors.orangeRed,
        ),
      ),
      leading: IconButton(
        onPressed: () {
          Navigator.of(ctx).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const AdminBottomNavBar(),
            ),
            (route) => false,
          );
        },
        icon: Icon(
          Icons.arrow_back_ios_new,
          size: 23.h,
          color: Colors.white,
        ),
      ),
      actions: actions,
    );
  }

  static Padding customTextField({
    required String hint,
    String? label,
    TextEditingController? controller,
    int? maxLength,
    int maxLines = 1,
    Widget? suffix,
    Widget? suffixIcon,
    GestureTapCallback? onTap,
    ValueChanged<String>? onChanged,
    EdgeInsetsGeometry? contentPadding,
    bool isObscureText = false,
    bool isReadOnly = false,
    bool isPadded = false,
    bool isNumberOnly = false,
    BoxConstraints? suffixConstraints,
    BoxConstraints? suffixIconConstraints,
    double suffixIconSize = 28, // 👈 icon size controllable
  }) {
    const textStyle = TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isPadded ? 0 : 10.w),
      child: TextFormField(
        controller: controller,
        maxLength: maxLength,
        maxLines: maxLines,
        obscureText: isObscureText,
        readOnly: isReadOnly,
        onTap: onTap,
        onChanged: onChanged,
        keyboardType: isNumberOnly ? TextInputType.number : TextInputType.name,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: textStyle,
          labelText: label ?? hint,
          labelStyle: textStyle,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: contentPadding,
          counterText: "",
          suffix: suffix != null
              ? ConstrainedBox(
                  constraints: suffixConstraints ??
                      const BoxConstraints(minWidth: 24, minHeight: 24),
                  child: suffix,
                )
              : null,
          suffixIcon: suffixIcon != null
              ? IconTheme(
                  data: IconThemeData(size: suffixIconSize),
                  child: suffixIcon,
                )
              : null,
          suffixIconConstraints: suffixIconConstraints ??
              const BoxConstraints(minWidth: 40, minHeight: 40),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  static customButtons() {
    return Padding(
      padding: EdgeInsets.all(10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
              onPressed: () {},
              style: ButtonStyle(
                  backgroundColor: const WidgetStatePropertyAll(Colors.white),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                      side: const BorderSide(),
                      borderRadius: BorderRadius.circular(10)))),
              child: Text(
                'Reset',
                style: GoogleFonts.roboto(color: Colors.black),
              )),
          SizedBox(
            width: 10.h,
          ),
        ],
      ),
    );
  }

  static customSingleButtons({
    required VoidCallback? onPressed,
    bool isEnabled = true,
    required String hint,
    double? width,
    Color? color,
    double? fonstSize,
    double? height,
  }) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(0),
                backgroundColor:
                    isEnabled ? color ?? appColors.primaryColor : Colors.grey,
                shape: ContinuousRectangleBorder(
                    borderRadius: BorderRadius.circular(10.sp)),
                fixedSize: Size(width ?? 280.w, height ?? 30.h)),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                // agar text bada hoga to shrink ho jayega
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    hint,
                    style: GoogleFonts.roboto(
                      fontSize: fonstSize ?? 13.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            )));
  }
}
