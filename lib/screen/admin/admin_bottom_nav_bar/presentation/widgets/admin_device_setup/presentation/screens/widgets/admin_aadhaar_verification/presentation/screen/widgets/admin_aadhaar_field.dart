import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/bloc/admin_aadhaar_verification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminAadhaarField extends StatelessWidget {
  const AdminAadhaarField({super.key});

  @override
  Widget build(BuildContext context) {
    final aadharcontr = BlocProvider.of<AdminAadhaarVerificationBloc>(context);
    return Column(
      children: [
        Row(children: [
          Expanded(
            flex: 2,
            child: AppConstants.customTextField(
              isNumberOnly: true,
              controller: aadharcontr.aadhaarController,
              hint: "Aadhaar Number",
              maxLength: 12,
            ),
          ),
          Expanded(
            flex: 1,
            child: BlocConsumer<AdminAadhaarVerificationBloc,
                AdminAadhaarVerificationState>(
              listener: (context, state) {
                if (state is AdminAadhaarVerificationOtpSentState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                } else if (state is AdminAadhaarVerificationOtpSentErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is AdminAadhaarVerificationFieldErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state
                    is AdminAadhaarVerificationConnectDeviceErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state
                    is AdminAadhaarVerificationConnectDeviceSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                }
              },
              builder: (context, state) {
                if (state is AdminAadhaarVerificationSendingOtpState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return AppConstants.customSingleButtons(
                    fonstSize: 13.sp,
                    onPressed: () {
                      aadharcontr
                          .add(AdminAadhaarVerificationSendOtpClickedEvent());
                    },
                    hint: "Send otp");
              },
            ),
          ),
        ]),
      ],
    );
  }
}
