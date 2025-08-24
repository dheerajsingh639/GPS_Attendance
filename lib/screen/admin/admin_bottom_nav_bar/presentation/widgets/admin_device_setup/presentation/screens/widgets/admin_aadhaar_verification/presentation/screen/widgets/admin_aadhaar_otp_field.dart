import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/bloc/admin_aadhaar_verification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminAadhaarOtpField extends StatelessWidget {
  const AdminAadhaarOtpField({super.key});

  @override
  Widget build(BuildContext context) {
    final aadharcontr = BlocProvider.of<AdminAadhaarVerificationBloc>(context);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: BlocBuilder<AdminAadhaarVerificationBloc,
                  AdminAadhaarVerificationState>(
                builder: (context, state) {
                  return AppConstants.customTextField(
                    hint: "Verify OTP",
                    isNumberOnly: true,
                    suffixIcon: GestureDetector(
                        onTap: () => aadharcontr
                            .add(AdminAadhaarVerificationOtpShowClickedEvent()),
                        child: Icon(
                          aadharcontr.isHidden
                              ? Icons.visibility
                              : Icons.visibility_off,
                          size: 20,
                        )),
                    isObscureText: aadharcontr.isHidden,
                    controller: aadharcontr.otpController,
                  );
                },
              ),
            ),
            Expanded(
              flex: 1,
              child: BlocConsumer<AdminAadhaarVerificationBloc,
                  AdminAadhaarVerificationState>(
                listener: (context, state) {
                  if (state is AdminAadhaarVerificationFieldErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state
                      is AdminAadhaarVerificationOtpVerifyErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state
                      is AdminAadhaarVerificationOtpVerifiedState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: true);
                  }
                },
                builder: (context, state) {
                  if (state is AdminAadhaarVerificationVerifyingOtpState) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return AppConstants.customSingleButtons(
                      isEnabled: aadharcontr.isOtpSent,
                      color: Colors.green,
                      onPressed: () {
                        aadharcontr.add(
                            AdminAadhaarVerificationVerifyOtpClickedEvent());
                      },
                      hint: "Verify");
                },
              ),
            ),
          ],
        )
      ],
    );
  }
}
