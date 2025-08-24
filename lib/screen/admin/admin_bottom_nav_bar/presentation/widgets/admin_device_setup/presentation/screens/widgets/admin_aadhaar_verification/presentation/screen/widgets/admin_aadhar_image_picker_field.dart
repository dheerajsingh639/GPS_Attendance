import 'dart:io';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/bloc/admin_aadhaar_verification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminAadharImagePickerField extends StatelessWidget {
  const AdminAadharImagePickerField({super.key});

  @override
  Widget build(BuildContext context) {
    final aadharcontr = BlocProvider.of<AdminAadhaarVerificationBloc>(context);

    return BlocBuilder<AdminAadhaarVerificationBloc,
        AdminAadhaarVerificationState>(
      builder: (context, state) {
        return aadharcontr.isOtpSuccess
            ? Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.w),
                      child: BlocBuilder<AdminAadhaarVerificationBloc,
                          AdminAadhaarVerificationState>(
                        builder: (context, state) {
                          return Container(
                            clipBehavior: Clip.hardEdge,
                            height: 120,
                            width: 120,
                            decoration:
                                const BoxDecoration(shape: BoxShape.circle),
                            child: aadharcontr.imageSelected == ""
                                ? Image.asset(
                                    "assets/user_image.png",
                                  )
                                : Image.file(
                                    File(aadharcontr.imageSelected),
                                    fit: BoxFit.cover,
                                  ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                        child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(children: [
                          Text(
                            "Match Your Face",
                            style: GoogleFonts.roboto(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.green),
                          ),
                          Text(
                            "With Aadhaar",
                            style: GoogleFonts.roboto(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.orange),
                          ),
                        ]),
                        IconButton(
                            onPressed: () {
                              aadharcontr.add(
                                  AdminAadhaarVerificationImagePickClickedEvent());
                            },
                            icon: Icon(
                              Icons.camera_alt,
                              size: 30.r,
                            ))
                      ],
                    ))
                  ])
                ],
              )
            : const SizedBox();
      },
    );
  }
}
