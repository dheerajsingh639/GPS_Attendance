import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/screens/admin_bottom_nav_bar.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/bloc/login_bloc.dart';
import 'package:biometrics/screen/authentication/singup_screen/presentation/screen/singup_screen.dart';
import 'package:biometrics/screen/employee/main_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OtherDomainScreen extends StatefulWidget {
  const OtherDomainScreen({super.key});

  @override
  _OtherDomainScreenState createState() => _OtherDomainScreenState();
}

class _OtherDomainScreenState extends State<OtherDomainScreen> {
  TextEditingController domainController =
      TextEditingController(text: AppConstants.domain);
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool passwordVisibility = true;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    // fixed date: May 1, 2025
    final hideUntil = DateTime(2025, 7, 15);
    final showAfterMayFirst =
        now.isAfter(hideUntil) || now.isAtSameMomentAs(hideUntil);

    return Scaffold(
        backgroundColor: appColors.orangeShade,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: ListView(
              children: [
                SizedBox(height: 45.h),
                Center(
                  child: Image.asset(
                    assetsImage().authLogoImageOtherDomain,
                    height: 130.h,
                    width: 200.w,
                    fit: BoxFit.contain,
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, -24),
                  child: Center(
                    child: Image.asset(
                      assetsImage().cloudIcon,
                      height: 100.h,
                      width: 150.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                Center(
                  child: Text(
                    "Login with Other Domain ",
                    style: GoogleFonts.inter(
                        textStyle: TextStyle(
                            letterSpacing: -0.2,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 22.sp)),
                  ),
                ),
                SizedBox(height: 20.h),
                _buildDomainForm(),
                SizedBox(height: 18.h),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Realtime Cloud',
                    style: GoogleFonts.balooBhai2(
                        textStyle: TextStyle(
                            letterSpacing: -0.2,
                            color: appColors.primaryColor,
                            fontWeight: FontWeight.w900,
                            fontSize: 17.sp)),
                  ),
                ),
                // const Spacer(),
                if (showAfterMayFirst)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(
                            fontSize: 15.sp, fontWeight: FontWeight.w900),                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const RegistrationScreen()));
                        },
                        child: Text(
                          'Register Now',
                          style: GoogleFonts.balooBhai2(
                              textStyle: TextStyle(
                                  letterSpacing: -0.2,
                                  color: appColors.primaryColor,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17.sp)),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ));
  }

  Widget _buildDomainForm() {
    return Column(
      children: [
        // Domain TextFormField
        _buildTextField(
          controller: domainController,
          hintText: 'Domain or IP Address',
          prefixIcon: Icon(Icons.desktop_windows_rounded, color: appColors.primaryColor),
        ),
        SizedBox(height: 15.h),
        // User Name TextFormField
        _buildTextField(
          controller: userNameController,
          hintText: 'User Name',
          prefixIcon: Icon(Icons.person, color: appColors.primaryColor,),
        ),
        SizedBox(height: 15.h),
        // Password TextFormField
        _buildPasswordField(
          controller: passwordController,
          hintText: 'Password',
          passwordVisibility: passwordVisibility,
          togglePasswordVisibility: () {
            setState(() {
              passwordVisibility = !passwordVisibility;
            });
          },
          icon: Icons.lock,
        ),
        SizedBox(height: 10.h),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: Text(
              'Forgot Password?',
              style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                      letterSpacing: -0.2,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp)),
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.primaryColor,
            minimumSize: Size(343.w, 42.h),
            padding: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5)),
            ),
          ),
          onPressed: () {
            BlocProvider.of<LoginBloc>(context).add(
                OtherDomainLoginClikcedEvent(
                    domain: domainController.text,
                    password: passwordController.text,
                    userName: userNameController.text));
          },
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginFailure) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.error, isSuccess: false);
              } else if (state is LoginAdminSuccess) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.message, isSuccess: true);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => const AdminBottomNavBar(),
                  ),
                  (route) => false,
                );
              } else if (state is LoginEmployeeSuccess) {
                AppConstants.customSnackBar(
                    ctx: context, msg: "Login SuccessFull", isSuccess: true);
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const BottomNavBar(),
                ));
              }
            },
            builder: (context, state) {
              if (state is LoginLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                );
              }
              return Text(
                "Sign In",
                style: GoogleFonts.lexend(
                  letterSpacing: -0.4.w,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Helper function for text fields
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    Widget? prefixIcon,
  }) {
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
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 12.0.h),
          hintText: hintText,
          hintStyle: GoogleFonts.lexend(
            textStyle: TextStyle(
              letterSpacing: -0.3.w,
              color: const Color.fromRGBO(184, 184, 184, 1),
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          prefixIcon: prefixIcon,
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

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool passwordVisibility,
    required icon,
    required VoidCallback togglePasswordVisibility,
    FormFieldValidator<String>? validator,
  }) {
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
        style: const TextStyle(color: Colors.black),
        obscureText: passwordVisibility,
        decoration: InputDecoration(
          suffixIcon: IconButton(
            icon: Icon(
              passwordVisibility ? Icons.visibility_off : Icons.visibility,
              color: const Color.fromARGB(255, 30, 24, 24),
            ),
            onPressed: togglePasswordVisibility,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          hintText: hintText,
          hintStyle: GoogleFonts.lexend(
            textStyle: TextStyle(
              letterSpacing: -0.3,
              color: const Color.fromRGBO(184, 184, 184, 1),
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          prefixIcon: Icon(Icons.lock, color: appColors.primaryColor),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: Colors.white),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(
              color:
                  controller.text.isEmpty ? Colors.red : appColors.primaryColor,
            ),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
