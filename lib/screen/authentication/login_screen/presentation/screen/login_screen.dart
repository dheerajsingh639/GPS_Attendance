import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/employee/main_bottom.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/bloc/login_bloc.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/widgets/forgot_password.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/screens/admin_bottom_nav_bar.dart';
import 'package:biometrics/screen/authentication/singup_screen/presentation/screen/singup_screen.dart';
import 'package:biometrics/screen/admin/signup/presntation/other_domain_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isMobileNumberSelected = true;
  TextEditingController phone = TextEditingController();
  TextEditingController loginName = TextEditingController();
  TextEditingController userName = TextEditingController();
  TextEditingController password = TextEditingController();
  bool passwordVisibility = true;
  bool isAdmin = false;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    // fixed date: May 1, 2025
    final hideUntil = DateTime(2025, 7, 15);
    final showAfterMayTen =
        now.isAfter(hideUntil) || now.isAtSameMomentAs(hideUntil);

    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
      child: Scaffold(
          extendBodyBehindAppBar: false,
          backgroundColor: appColors.orangeShade,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ListView(
                children: [
                  // isMobileNumberSelected
                  // SizedBox(
                  //   height: 260.h,
                  // ),
                  SizedBox(
                    height: 60.h,
                  ),
                  // Center(
                  //   child: Image.asset(
                  //     assetsImage().authlogoImage,
                  //     height: 110.h,
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
                  // SizedBox(height: 15.h),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 110.h,
                        width: 200.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              assetsImage().authLogoImageOtherDomain,
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Container(
                        height: 80.h,
                        width: 200.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              assetsImage().cloudIcon,
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              isMobileNumberSelected = true;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            backgroundColor: isMobileNumberSelected
                                ? appColors.primaryColor
                                : Colors.white,
                            side: BorderSide(
                                color: !isMobileNumberSelected
                                    ? Colors.black
                                    : appColors.primaryColor,
                                width: 1),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: Text(
                              'Mobile Number',
                              style: GoogleFonts.roboto(
                                  textStyle: TextStyle(
                                      letterSpacing: -0.2,
                                      color: !isMobileNumberSelected
                                          ? Colors.black
                                          : Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 15.sp)),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 15.w),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              isMobileNumberSelected = false;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            backgroundColor: !isMobileNumberSelected
                                ? appColors.primaryColor
                                : Colors.white,
                            side: BorderSide(
                                color: !isMobileNumberSelected
                                    ? appColors.primaryColor
                                    : Colors.black,
                                width: 1),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: Text(
                              'Corporate ID',
                              style: GoogleFonts.roboto(
                                  textStyle: TextStyle(
                                      letterSpacing: -0.2,
                                      color: !isMobileNumberSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w900,
                                      fontSize: 15.sp)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // isMobileNumberSelected
                  //     ? SizedBox(height: 30.h)
                  SizedBox(height: 20.h),
                  isMobileNumberSelected
                      ? _buildMobileNumberForm()
                      : _buildCorporateIDForm(),
                  // isMobileNumberSelected
                  //     ? SizedBox(height: 20.h)
                  SizedBox(height: 65.h),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const OtherDomainScreen()));
                    },
                    child: Text(
                      'Cloud Login',
                      style: GoogleFonts.balooBhai2(
                          textStyle: TextStyle(
                              letterSpacing: -0.2,
                              color: appColors.primaryColor,
                              fontWeight: FontWeight.w900,
                              fontSize: 20.sp)),
                    ),
                  ),
                  if (showAfterMayTen)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            "Don't have an account?",
                            style: TextStyle(
                              fontSize: 15.sp, // responsive font
                              fontWeight: FontWeight.w900,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1, // ek hi line me rahe
                            overflow: TextOverflow.ellipsis, // agar jagah kam ho to ...
                          ),
                        ),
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
          )),
    );
  }

  Widget _buildMobileNumberForm() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.0.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: TextFormField(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            controller: phone,
            maxLength: 10,
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              counterText: "",
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 12.0.h),
              hintText: 'Mobile Number',
              hintStyle: GoogleFonts.lexend(
                textStyle: TextStyle(
                  letterSpacing: -0.3.w,
                  color: const Color.fromRGBO(184, 184, 184, 1),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              prefixIcon: Icon(Icons.phone, color: appColors.primaryColor),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0.r),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0.r),
                borderSide: BorderSide(
                  color:
                      phone.text.isEmpty ? Colors.red : appColors.primaryColor,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 30.h),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.primaryColor,
            minimumSize: Size(877.w, 42.h),
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20.r)),
            ),
          ),
          onPressed: () {
            if (phone.text.trim().length == 10) {
              BlocProvider.of<LoginBloc>(context)
                  .add(EmployeeMobileLoginClikcedEvent(mobile: phone.text));
            } else {
              AppConstants.customSnackBar(
                  ctx: context,
                  msg: "enter a valid phone number",
                  isSuccess: false);
            }
          },
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is EmployeeMobileLoginSuccessState) {
                setState(() {
                  isMobileNumberSelected = false;
                  loginName.text = state.coorperateId;
                  phone.clear();
                });
              } else if (state is EmployeeMobileLoginErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              } else if (state is EmployeeMobileLoginErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            },
            builder: (context, state) {
              if (state is EmployeeMobileLoginCheckingState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Text(
                "Process",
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

  Widget _buildCorporateIDForm() {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginAdminSuccess) {
          AppConstants.customSnackBar(
              ctx: context, msg: "Login Successfull", isSuccess: true);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const AdminBottomNavBar(),
            ),
            (route) => false,
          );
        } else if (state is LoginEmployeeSuccess) {
          AppConstants.customSnackBar(
              ctx: context, msg: "Login Successfull", isSuccess: true);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const BottomNavBar(),
            ),
            (route) => false,
          );
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            Container(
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
                controller: loginName,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                      horizontal: 20.0.w, vertical: 12.0.h),
                  hintText: 'Corperate ID',
                  hintStyle: GoogleFonts.lexend(
                    textStyle: TextStyle(
                      letterSpacing: -0.3.w,
                      color: const Color.fromRGBO(184, 184, 184, 1),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(FontAwesomeIcons.idCard,
                          color: appColors.primaryColor)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0.r),
                    borderSide: BorderSide(
                        color: Colors.grey.shade300), // Light grey line
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0.r),
                    borderSide: BorderSide(
                      color: phone.text.isEmpty
                          ? Colors.red
                          : appColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 15.h),
            Container(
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
                validator: (value) {
                  if (RegExp(r'^[0-9]+$').hasMatch(value!) || value.isEmpty) {
                    isAdmin = false;
                  } else {
                    isAdmin = true;
                  }
                  return;
                },
                controller: userName,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                      horizontal: 20.0.w, vertical: 12.0.h),
                  hintText: 'User Name',
                  hintStyle: GoogleFonts.lexend(
                    textStyle: TextStyle(
                      letterSpacing: -0.3.w,
                      color: const Color.fromRGBO(184, 184, 184, 1),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  prefixIcon: Icon(Icons.person, color: appColors.primaryColor),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0.r),
                    borderSide: BorderSide(
                        color: Colors.grey.shade300), // Light grey line
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0.r),
                    borderSide: BorderSide(
                      color: phone.text.isEmpty
                          ? Colors.red
                          : appColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 15.h),
            Container(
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
                controller: password,
                obscureText: passwordVisibility,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    icon: Icon(
                        passwordVisibility
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey.shade600),
                    onPressed: () {
                      setState(() {
                        passwordVisibility = !passwordVisibility;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                      horizontal: 20.0.w, vertical: 12.0.h),
                  hintText: 'Password',
                  hintStyle: GoogleFonts.lexend(
                    textStyle: TextStyle(
                      letterSpacing: -0.3.w,
                      color: const Color.fromRGBO(184, 184, 184, 1),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  prefixIcon: Icon(Icons.lock, color: appColors.primaryColor),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0.r),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0.r),
                    borderSide: BorderSide(
                      color: phone.text.isEmpty
                          ? Colors.red
                          : appColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  if (isAdmin) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const ForgotPasswordScreen()));
                  } else if (!isAdmin && userName.text.trim().isNotEmpty) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "Please contact the HR",
                        isSuccess: false);
                  } else if ((!isAdmin && userName.text.trim().isEmpty)) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "Please enter the User Name",
                        isSuccess: false);
                  }
                },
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
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20.r)),
                ),
              ),
              onPressed: () {
                context.read<LoginBloc>().add(LoginRequested(
                      loginName: loginName.text.trim(),
                      userName: userName.text.trim(),
                      password: password.text.trim(),
                    ));
              },
              child: BlocBuilder<LoginBloc, LoginState>(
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
      },
    );
  }
}
