import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/bloc/admin_access_control_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/screen/widgets/admin_assign_validity_button.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/screen/widgets/admin_assign_validity_first_part.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/screen/widgets/admin_assign_validity_second_part.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminAssignValidity extends StatelessWidget {
  const AdminAssignValidity({super.key});

  @override
  Widget build(BuildContext context) {
    // final accessContr =
    BlocProvider.of<AdminAccessControlReportBloc>(context).add(
        AdminAccessControlReportPassDeviceEvent(
            devices:
                BlocProvider.of<AdminPhotoEnrollBloc>(context).deviceList));
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Assign Validity"),
      body: ListView(
        children: const [
          AdminAssignValidityFirstPart(),
          AdminAssignValiditySecondPart(),
          AdminAssignValidityButton(),
        ],
      ),
    );
  }
}
