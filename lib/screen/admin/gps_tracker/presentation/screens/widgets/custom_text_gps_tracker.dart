import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextGpsTracker {
  static customText(
      {required String title, required String value, int width = 100}) {
    return Row(
      children: [
        SizedBox(
          width: width.w,
          child: Text(
            title,
            style: GoogleFonts.roboto(
                color: Colors.grey,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          ":  ",
          style: GoogleFonts.roboto(
              color: Colors.black,
              fontSize: 11.sp,
              fontWeight: FontWeight.bold),
        ),
        Expanded(
            child: SizedBox(
          child: Text(
            value,
            style: GoogleFonts.roboto(
                color: Colors.black,
                fontSize: 10.sp,
                fontWeight: FontWeight.bold),
          ),
        ))
      ],
    );
  }
}
