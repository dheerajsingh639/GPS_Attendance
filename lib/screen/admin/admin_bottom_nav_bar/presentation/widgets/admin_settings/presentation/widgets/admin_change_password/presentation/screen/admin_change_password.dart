import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/bloc/admin_settings_bloc.dart';
import 'package:biometrics/screen/authentication/login_screen/presentation/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminChangePassword extends StatelessWidget {
  const AdminChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsContr = BlocProvider.of<AdminSettingsBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Change Password"),
      body: Column(
        children: [
          SizedBox(
            height: 10.h,
          ),
          AppConstants.customTextField(
              hint: "Old Password",
              controller: settingsContr.oldPasswordController),
          SizedBox(
            height: 20.h,
          ),
          AppConstants.customTextField(
              hint: "New Password",
              controller: settingsContr.newPasswordController),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: () {
                        settingsContr
                            .add(AdminSettingsChangePasswordClickedEvent());
                      },
                      style: ButtonStyle(
                          minimumSize: WidgetStatePropertyAll(
                              Size(double.infinity, 40.h)),
                          shape: const WidgetStatePropertyAll(
                              ContinuousRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          backgroundColor: const WidgetStatePropertyAll(
                            appColors.primaryColor
                          )),
                      child:
                          BlocConsumer<AdminSettingsBloc, AdminSettingsState>(
                        listener: (context, state) {
                          if (state is AdminSettingsFieldErrorState) {
                            AppConstants.customSnackBar(
                                ctx: context, msg: state.msg, isSuccess: false);
                          } else if (state is AdminSettingsChangeErrorState) {
                            AppConstants.customSnackBar(
                                ctx: context, msg: state.msg, isSuccess: false);
                          } else if (state is AdminSettingsChangeSuccessState) {
                            AppConstants.customSnackBar(
                                ctx: context, msg: state.msg, isSuccess: true);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                              (route) => false,
                            );
                          }
                        },
                        builder: (context, state) {
                          if (state is AdminSettingsChangingState) {
                            return const Center(
                                child: CircularProgressIndicator(
                              color: Colors.white,
                            ));
                          }
                          return Text(
                            "Save",
                            style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 15.h,
                                fontWeight: FontWeight.w500),
                          );
                        },
                      )),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
