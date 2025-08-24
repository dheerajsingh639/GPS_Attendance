import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminAccessControl extends StatelessWidget {
  const AdminAccessControl({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Access Control"),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Under Maintainance....",
              style: GoogleFonts.roboto(
                  fontSize: 17.sp, color: appColors.primaryColor),
            ),
          )
        ],
      ),
    );
  }
}
