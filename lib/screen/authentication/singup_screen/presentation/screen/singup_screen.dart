import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/authentication/singup_screen/presentation/bloc/signup_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController corporateNameController = TextEditingController();
  final TextEditingController corporateIDController = TextEditingController();
  // final TextEditingController loginNameController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool passwordVisibility = true;
  bool isOtpSent = false;
  bool isLoading = false;

  bool isOtpVerified = false;
  bool isOtpLoading = false;

  void _showOtpDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text("Enter OTP"),
              content: TextField(
                controller: otpController,
                decoration: const InputDecoration(hintText: "Enter OTP"),
                // enabled: !isOtpLoading,
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      isOtpLoading = true;
                    });
                    BlocProvider.of<SignupBloc>(context).add(
                      VerifyOtpEvent(
                        otpController.text,
                        emailController.text,
                        phoneController.text,
                      ),
                    );
                  },
                  child: const Text("Verify"),
                ),
                TextButton(
                  onPressed: () {
                    otpController.clear();
                    Navigator.of(context).pop();
                  },
                  child: const Text("Cancel"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.orangeShade,
      body: BlocListener<SignupBloc, SignupState>(
        listener: (context, state) {
          if (state is ShowOtpDialogState) {
            setState(() {
              isOtpLoading = false;
            });
            _showOtpDialog();
            setState(() {
              isOtpSent = true;
            });
          } else if (state is OtpVerifiedState) {
            otpController.clear();
            setState(() {
              isOtpVerified = true;
              isOtpLoading = false;
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('OTP Verified')),
              );
            });
          } else if (state is SignupSuccess) {
            setState(() {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Registration Successful')),
              );
              Navigator.of(context).pop();
            });
          } else if (state is SignupError) {
            setState(() {
              isOtpLoading = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is SignupLoading) {
            setState(() {});
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(height: 10.h),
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
                    height: 70.h,
                    width: 200.w,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  "New Registration",
                  style: GoogleFonts.inter(
                    textStyle: TextStyle(
                      letterSpacing: -0.2,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 22.sp,
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                _buildRegistrationForm(),
                SizedBox(height: 20.h),
                _buildSignInRedirect(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return Column(
      children: [
        SizedBox(height: 12.h),
        _buildTextField(
          controller: corporateNameController,
          hintText: 'Corporate Name',
          prefixIcon: Icon(Icons.person, color: appColors.primaryColor),
          enabled: true,
          validator: (value) => value!.isEmpty ? "Enter Full Name" : null,
        ),
        SizedBox(height: 12.h),
        _buildTextField(
          controller: emailController,
          hintText: 'Email',
          prefixIcon: Icon(Icons.mail, color: appColors.primaryColor),
          enabled: true,
          validator: (value) {
            if (value!.isEmpty ||
                !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                    .hasMatch(value)) {
              return 'Enter a valid email!';
            }
            return null;
          },
        ),
        SizedBox(height: 12.h),
        _buildTextField(
          keyboardType: TextInputType.phone,
          controller: phoneController,
          hintText: 'Phone Number',
          prefixIcon: Icon(Icons.phone, color: appColors.primaryColor),
          enabled: true,
          validator: (value) {
            if (value!.isEmpty || !RegExp(r'^[0-9]{10}$').hasMatch(value)) {
              return 'Enter a valid phone number!';
            }
            return null;
          },
        ),
        SizedBox(height: 10.h),
        Align(
          alignment: Alignment.centerRight,
          child: isOtpLoading
              ? const CircularProgressIndicator()
              : TextButton(
                  onPressed: () {
                    if (emailController.text.isEmpty ||
                        phoneController.text.isEmpty ||
                        !RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
                            .hasMatch(emailController.text) ||
                        !RegExp(r'^[0-9]{10}$')
                            .hasMatch(phoneController.text)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                'Please enter valid email and phone number')),
                      );
                      return;
                    }
                    setState(() {
                      isOtpLoading = true;
                    });
                    BlocProvider.of<SignupBloc>(context).add(SendOtpEvent(
                      emailController.text,
                      phoneController.text,
                    ));
                  },
                  child:  Text("Send OTP",style: GoogleFonts.balooBhai2(
                      textStyle: TextStyle(
                          letterSpacing: -0.2,
                          color: appColors.primaryColor,
                          fontWeight: FontWeight.w900,
                          fontSize: 17.sp)),),
                ),
        ),
        SizedBox(height: 12.h),
        _buildTextField(
          controller: corporateIDController,
          hintText: 'Corporate ID',
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(FontAwesomeIcons.idCard, color: appColors.primaryColor),
          ),
          enabled: isOtpVerified,
          validator: (value) => value!.isEmpty ? "Enter Corporate ID" : null,
        ),
        // SizedBox(height: 12.h),
        // _buildTextField(
        //   controller: loginNameController,
        //   hintText: 'Login Name',
        //   enabled: isOtpVerified,
        //   validator: (value) => value!.isEmpty ? "Enter Login Name" : null,
        // ),
        SizedBox(height: 12.h),
        _buildTextField(
          controller: userNameController,
          hintText: 'User Name',
          prefixIcon: Icon(Icons.perm_identity_rounded, color: appColors.primaryColor),
          enabled: isOtpVerified,
          validator: (value) => value!.isEmpty ? "Enter User Name" : null,
        ),
        SizedBox(height: 15.h),
        _buildPasswordField(
          controller: passwordController,
          hintText: 'Password',
          passwordVisibility: passwordVisibility,
          enabled: isOtpVerified,
          validator: (value) {
            if (value!.isEmpty || value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
          togglePasswordVisibility: () {
            setState(() {
              passwordVisibility = !passwordVisibility;
            });
          },
        ),
        SizedBox(height: 20.h),
        // isLoading
        //     ? const CircularProgressIndicator()
        //     :
        BlocBuilder<SignupBloc, SignupState>(
          builder: (context, state) {
            if (state is SignupLoading) {
              return const CircularProgressIndicator();
            }
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColors.primaryColor,
                minimumSize: Size(343.w, 42.h),
                padding: EdgeInsets.zero,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
              ),
              onPressed: () {
                if (corporateIDController.text.isEmpty ||
                    // loginNameController.text.isEmpty ||
                    userNameController.text.isEmpty ||
                    passwordController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter all fields')),
                  );
                  return;
                }

                if (passwordController.text.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Password must be at least 6 characters')),
                  );
                  return;
                }

                // setState(() {
                //   isLoading = true;
                // });

                BlocProvider.of<SignupBloc>(context).add(RegisterUserEvent(
                  companyName: corporateNameController.text,
                  email: emailController.text,
                  phone: phoneController.text,
                  corporateId: corporateIDController.text,
                  // loginName: loginNameController.text,
                  userName: userNameController.text,
                  password: passwordController.text,
                ));
              },
              child: Text(
                "Register",
                style: GoogleFonts.lexend(
                  letterSpacing: -0.4.w,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSignInRedirect() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            'Already have an account?',
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            "Sign In",
            style: GoogleFonts.balooBhai2(
                textStyle: TextStyle(
                    letterSpacing: -0.2,
                    color: appColors.primaryColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 17.sp)),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required bool enabled,
    required FormFieldValidator<String>? validator,
    Widget? prefixIcon,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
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
        controller: controller,
        enabled: enabled,
        style:
            const TextStyle(color: Colors.black), // Change text color to black
        keyboardType: keyboardType,
        decoration: InputDecoration(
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
          prefixIcon: prefixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: Colors.grey.shade100),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(
              color:
                  controller.text.isEmpty ? Colors.red : Colors.grey.shade100,
            ),
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool passwordVisibility,
    required bool enabled,
    required String? Function(String?)? validator,
    required VoidCallback togglePasswordVisibility,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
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
        controller: controller,
        obscureText: passwordVisibility,
        enabled: enabled,
        decoration: InputDecoration(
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
          suffixIcon: IconButton(
            icon: Icon(
                passwordVisibility ? Icons.visibility_off : Icons.visibility),
            onPressed: togglePasswordVisibility,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: Colors.grey.shade100),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(
              color:
                  controller.text.isEmpty ? Colors.red : Colors.grey.shade100,
            ),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
