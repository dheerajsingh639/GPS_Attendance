import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/presentation/screen/widgets/admin_remote_enroll_first_part.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/presentation/screen/widgets/admin_remote_enroll_second_part.dart';
import 'package:flutter/material.dart';

class AdminRemoteEnroll extends StatelessWidget {
  const AdminRemoteEnroll({super.key});

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppConstants.customAppBar(ctx: context, title: "Remote Enroll"),
        body: ListView(
          children: const [
            AdminRemoteEnrollFirstPart(),
            AdminRemoteEnrollSecondPart(),
          ],
        ),
      ),
    );
  }
}
