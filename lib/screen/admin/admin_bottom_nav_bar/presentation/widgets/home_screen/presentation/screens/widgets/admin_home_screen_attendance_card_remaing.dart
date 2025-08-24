import 'package:auto_size_text/auto_size_text.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/bloc/admin_home_screen_bloc.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminHomeScreenAttendanceCardRemaining extends StatelessWidget {
  const AdminHomeScreenAttendanceCardRemaining({super.key});

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<AdminHomeScreenBloc>(context);

    return Container(
      width: double.infinity,
      height: 20.h,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.h),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              homeContr.attendaceTitle[4],
              style: GoogleFonts.roboto(
                  fontSize: 18.sp, fontWeight: FontWeight.w900),
            ),
            SizedBox(
              width: 10.w,
            ),
            BlocConsumer<AdminHomeScreenBloc, AdminHomeScreenState>(
              listener: (context, state) {
                if (state is AdminHomeScreenShowLicenseWarningState) {
                  homeContr.customDialog(
                      context: context, index: 0, msg: state.msg);
                } else if (state is AdminHomeScreenUpdatePopupState) {
                  homeContr.customDialog(
                      context: context, index: 1, msg: state.msg);
                } else if (state is AdminHomeScreenLogoutState) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                  AppConstants.customSnackBar(
                      ctx: context,
                      msg: state.msg,
                      isSuccess: true,
                      isWarning: true);
                } else if (state is AdminHomeScreenShowLicenseRenewErrorState) {
                  AppConstants.customSnackBar(
                    ctx: context,
                    msg: state.msg,
                    isSuccess: false,
                  );
                } else if (state
                    is AdminHomeScreenGotEmployeesCountErrorState) {
                  AppConstants.customSnackBar(
                    ctx: context,
                    msg: state.msg,
                    isSuccess: false,
                  );
                }
              },
              builder: (context, state) {
                return Flexible(
                  child: AutoSizeText(
                    "${homeContr.attendanceDetails.isEmpty ? "0" : homeContr.attendanceDetails[4]} days",
                    style: GoogleFonts.roboto(
                      color: appColors.primaryColor,
                      fontSize: 16.sp, // max font size
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    minFontSize: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
