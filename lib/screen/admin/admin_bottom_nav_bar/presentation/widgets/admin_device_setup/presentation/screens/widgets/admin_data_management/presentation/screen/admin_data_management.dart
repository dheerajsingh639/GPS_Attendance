import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/widgets/admin_data_management_first_part.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/widgets/admin_data_management_second_part.dart';
// import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

class AdminDataManagement extends StatelessWidget {
  const AdminDataManagement({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider.of<AdminPhotoEnrollBloc>(context)
    //     .add(AdminPhotoEnrollGetAllDeviceEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Data Management"),
      body: ListView(
        children: const [
          AdminDataManagementFirstPart(),
          AdminDataManagementSecondPart(),
        ],
      ),
    );
  }
}
