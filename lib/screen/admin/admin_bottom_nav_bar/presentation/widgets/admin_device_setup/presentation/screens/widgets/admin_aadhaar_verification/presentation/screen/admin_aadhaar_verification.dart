import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/bloc/admin_aadhaar_verification_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/screen/widgets/admin_aadhaar_field.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/screen/widgets/admin_aadhaar_otp_field.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/screen/widgets/admin_aadhar_image_picker_field.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/screen/widgets/admin_photo_verification_field.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminAadhaarVerification extends StatelessWidget {
  const AdminAadhaarVerification({super.key});

  @override
  Widget build(BuildContext context) {
    final aadhaarContr = BlocProvider.of<AdminAadhaarVerificationBloc>(context);
    aadhaarContr.add(AdminAadhaarVerificationClearAllEvent());
    aadhaarContr.add(AdminAadhaarVerificationDevicePassingEvent(
        deviceList: BlocProvider.of<AdminPhotoEnrollBloc>(context).deviceList));
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "Aadhaar Verification"),
      body: SingleChildScrollView(
        child: Column(
          spacing: 15.h,
          children: const [
            SizedBox(),
            AdminAadhaarField(),
            AdminAadhaarOtpField(),
            AdminPhotoVerificationField(),
            AdminAadharImagePickerField(),
          ],
        ),
      ),
    );
  }
}
