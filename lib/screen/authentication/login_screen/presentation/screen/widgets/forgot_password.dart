import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginContr = context.read<LoginBloc>();
    return Scaffold(
        backgroundColor: appColors.orangeShade,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ListView(
              children: [
                SizedBox(height: 120.h),
                Center(
                  child: Image.asset(
                    assetsImage().authLogoImageOtherDomain,
                    height: 110.h,
                    width: 200.w,
                    fit: BoxFit.contain,
                  ),
                ),
                Center(
                  child: Image.asset(
                    assetsImage().cloudIcon,
                    height: 90.h,
                    width: 200.w,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 30.h),
                // Forgot Password Text
                Text(
                  "Forgot Password",
                  style: GoogleFonts.inter(
                      textStyle: TextStyle(
                          letterSpacing: -0.2,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 25.sp)),
                ),
                SizedBox(height: 30.h),
                // Form with Corporate ID and Email ID fields
                _buildTextField(
                    controller: loginContr.forgotPhoneController,
                    hintText: 'Phone Number',
                    prefixIcon: Icon(Icons.phone, color: appColors.primaryColor),
                    maxLength: 10,
                    isNumber: true),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    const Expanded(
                      child: Divider(
                        color: appColors.primaryColor,
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Text(
                      "OR",
                      style: GoogleFonts.lexend(
                        textStyle: TextStyle(
                          letterSpacing: -0.3.w,
                          color: const Color.fromRGBO(184, 184, 184, 1),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    const Expanded(
                      child: Divider(
                        color: appColors.primaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),

                _buildTextField(
                    controller: loginContr.forgotEmailController,
                    hintText: 'Email ID',
                    prefixIcon: Icon(Icons.mail, color: appColors.primaryColor),
                    isNumber: false),
                SizedBox(height: 30.h),
                // Request New Password Button
                BlocListener<LoginBloc, LoginState>(
                  listener: (context, state) {
                    if (state is EmployeeForgetPasswordSuccessState) {
                      AppConstants.customSnackBar(
                          ctx: context,
                          msg: "Resetted password sent",
                          isSuccess: true);
                      Navigator.of(context).pop();
                    } else if (state is EmployeeForgetPasswordErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    }
                  },
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryColor,
                      minimumSize: Size(343.w, 42.h),
                      padding: EdgeInsets.zero,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                    onPressed: () async {
                      if (loginContr.forgotEmailController.text.isEmpty &&
                          loginContr.forgotPhoneController.text.isEmpty) {
                        AppConstants.customSnackBar(
                            ctx: context,
                            msg: "Please Select Any Method to Change Password",
                            isSuccess: false);
                      } else if (loginContr
                              .forgotEmailController.text.isNotEmpty &&
                          loginContr.forgotPhoneController.text.isNotEmpty) {
                        AppConstants.customSnackBar(
                            ctx: context,
                            msg: "Please Select One Method to Change Password",
                            isSuccess: false);
                      } else if (loginContr
                              .forgotEmailController.text.isEmpty &&
                          loginContr.forgotPhoneController.text.trim().length !=
                              10) {
                        AppConstants.customSnackBar(
                            ctx: context,
                            msg: "Please enter a 10 digit number",
                            isSuccess: false);
                      } else {
                        if (loginContr.forgotEmailController.text.isNotEmpty) {
                          loginContr.add(EmployeeClikcedForgetPasswordEvent(
                              isEmail: true));
                        } else if (loginContr
                            .forgotPhoneController.text.isNotEmpty) {
                          loginContr.add(EmployeeClikcedForgetPasswordEvent(
                              isEmail: false));
                        }
                      }
                    },
                    child: Text(
                      "Request New Password",
                      style: GoogleFonts.lexend(
                        letterSpacing: -0.4.w,
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  // Helper function for text fields
  Widget _buildTextField(
      {required TextEditingController controller,
      required String hintText,
        Widget? prefixIcon,
      int? maxLength,
      required bool isNumber}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), // Shadow position
          ),
        ],
      ),
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        controller: controller,
        maxLength: maxLength,
        keyboardType:
            isNumber ? TextInputType.number : TextInputType.emailAddress,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 12.0.h),
          hintText: hintText,
          prefixIcon: prefixIcon,
          counterText: "",
          hintStyle: GoogleFonts.lexend(
            textStyle: TextStyle(
              letterSpacing: -0.3.w,
              color: const Color.fromRGBO(184, 184, 184, 1),
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0.r),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0.r),
            borderSide: BorderSide(
              color:
                  controller.text.isEmpty ? Colors.red : appColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
