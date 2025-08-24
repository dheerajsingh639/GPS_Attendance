import 'dart:convert';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/bloc/admin_aadhaar_verification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminPhotoVerificationField extends StatelessWidget {
  const AdminPhotoVerificationField({super.key});

  @override
  Widget build(BuildContext context) {
    final aadharcontr = BlocProvider.of<AdminAadhaarVerificationBloc>(context);

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: BlocBuilder<AdminAadhaarVerificationBloc,
              AdminAadhaarVerificationState>(
            builder: (context, state) {
              return aadharcontr.isOtpSuccess
                  ? Material(
                      color: Colors.white,
                      clipBehavior: Clip.hardEdge,
                      borderRadius: BorderRadius.all(Radius.circular(10.r)),
                      elevation: 10,
                      child: Container(
                        padding: EdgeInsets.all(15.h),
                        width: double.infinity,
                        child: Column(
                          spacing: 10.h,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              spacing: 11.w,
                              children: [
                                Column(
                                  spacing: 10.h,
                                  children: [
                                    SizedBox(
                                        height: 100.h,
                                        child: Image.memory(base64Decode(
                                            aadharcontr.response!
                                                .data["data"]["photo_link"]
                                                .toString()
                                                .substring(23)))),
                                    // ElevatedButton(
                                    //     onPressed: () {
                                    //       aadharcontr.add(
                                    //           AdminAadhaarVerificationFaceMatchClickedEvent());
                                    //     },
                                    //     style: ButtonStyle(
                                    //         backgroundColor:
                                    //             const WidgetStatePropertyAll(
                                    //                 Colors.green),
                                    //         padding: WidgetStatePropertyAll(
                                    //             EdgeInsets.all(0.w)),
                                    //         fixedSize:
                                    //             const WidgetStatePropertyAll(
                                    //                 Size(90, 50)),
                                    //         shape: WidgetStatePropertyAll(
                                    //             RoundedRectangleBorder(
                                    //                 borderRadius:
                                    //                     BorderRadius.circular(
                                    //                         10)))),
                                    //     child: BlocConsumer<
                                    //         AdminAadhaarVerificationBloc,
                                    //         AdminAadhaarVerificationState>(
                                    //       listener: (context, state) {
                                    //         if (state
                                    //             is AdminAadhaarVerificationPhotoVerifyErrorState) {
                                    //           AppConstants.customSnackBar(
                                    //               ctx: context,
                                    //               msg: state.msg,
                                    //               isSuccess: false);
                                    //         } else if (state
                                    //             is AdminAadhaarVerificationPhotoVerifiedState) {
                                    //           AppConstants.customSnackBar(
                                    //               ctx: context,
                                    //               msg: state.msg,
                                    //               isSuccess: true);
                                    //         }
                                    //       },
                                    //       builder: (context, state) {
                                    //         return state
                                    //                 is AdminAadhaarVerificationPhotoVerifyingState
                                    //             ? const Center(
                                    //                 child:
                                    //                     CircularProgressIndicator(
                                    //                 color: Colors.white,
                                    //               ))
                                    //             : Text(
                                    //                 'Verify Face',
                                    //                 style: GoogleFonts.roboto(
                                    //                     fontSize: 10.sp,
                                    //                     fontWeight:
                                    //                         FontWeight.bold,
                                    //                     color: Colors.white),
                                    //               );
                                    //       },
                                    //     )),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 5.h,
                                  children: [
                                    const SizedBox(),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 70.w,
                                          child: Text(
                                            "Name",
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                        Text(
                                          ": ",
                                          style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400),
                                        ),
                                        SizedBox(
                                          width: 125.w,
                                          child: Text(
                                            '${aadharcontr.response!.data["data"]["name"]}',
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 70.w,
                                          child: Text(
                                            "Aadhaar No",
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                        Text(
                                          ": ",
                                          style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400),
                                        ),
                                        SizedBox(
                                          width: 125.w,
                                          child: Text(
                                            aadharcontr.aadhaarController.text
                                                .trim(),
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: 80.w,
                                  child: Text(
                                    "Father Name",
                                    style: GoogleFonts.roboto(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ),
                                Text(
                                  ": ",
                                  style: GoogleFonts.roboto(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400),
                                ),
                                Expanded(
                                  child: SizedBox(
                                    child: Text(
                                      '${aadharcontr.response!.data["data"]["care_of"]}',
                                      style: GoogleFonts.roboto(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: 80.w,
                                  child: Text(
                                    "Address",
                                    style: GoogleFonts.roboto(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ),
                                Text(
                                  ": ",
                                  style: GoogleFonts.roboto(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400),
                                ),
                                Expanded(
                                  child: SizedBox(
                                    child: Text(
                                      '${aadharcontr.response!.data["data"]["address"]} ',
                                      style: GoogleFonts.roboto(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  : Center(
                      child: Text(
                        "Please Verify Aadhaar First",
                        style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
                      ),
                    );
            },
          ),
        )
      ],
    );
  }
}
