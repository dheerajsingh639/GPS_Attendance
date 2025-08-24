import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_aadhaar_verification/presentation/screen/admin_aadhaar_verification.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control/presentation/screen/admin_access_control.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/screen/admin_access_control_report.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/admin_data_management.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/screen/admin_photo_enroll.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/presentation/screen/admin_remote_enroll.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDeviceSetup extends StatelessWidget {
  const AdminDeviceSetup({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<AdminPhotoEnrollBloc>(context)
        .add(AdminPhotoEnrollGetAllDeviceEvent());
    List<Map<String, String>> deviceSetupItems = [
      {"Access Control": assetsImage().accessControlIcon},
      {"Data Management": assetsImage().dataManagementIcon},
      {"Manage user date validity": assetsImage().userDateValidityIcon},
      {"Remote Enroll": assetsImage().remoteEnrollIcon},
      {"Enroll User From Photo": assetsImage().enrollUserPhotoIcon},
    ];
    List<dynamic> deviceSetupPages = const [
      AdminAccessControl(),
      AdminDataManagement(),
      AdminAccessControlReport(),
      AdminRemoteEnroll(),
      AdminPhotoEnroll(),
      AdminAadhaarVerification(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.bottomAppBar(
        ctx: context,
        title: "Device Setup",
      ),
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.all(20.h),
            child: Column(
                children: List.generate(
              deviceSetupItems.length,
              (index) {
                return GestureDetector(
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => deviceSetupPages[index],
                  )),
                  child: Container(
                    margin: EdgeInsets.only(bottom: 10.h),
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.black12),
                        borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      leading: Image.asset(
                        deviceSetupItems[index].entries.first.value,
                        height: 35.h, // same size as before
                        width: 35.h,
                      ),
                      title: Text(
                        deviceSetupItems[index].entries.first.key,
                        style: GoogleFonts.roboto(
                            fontWeight: FontWeight.w500, fontSize: 14.sp),
                      ),
                    ),
                  ),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}
