import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/screen/widgets/admin_photo_enroll_first_part.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/screen/widgets/admin_photo_enroll_second_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminPhotoEnroll extends StatelessWidget {
  const AdminPhotoEnroll({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<AdminPhotoEnrollBloc>(context)
        .add(AdminPhotoEnrollClearAllEvent());
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppConstants.customAppBar(ctx: context, title: "Photo Enroll"),
        body: ListView(
          children: const [
            AdminPhotoEnrollFirstPart(),
            AdminPhotoEnrollSecondPart(),
          ],
        ),
      ),
    );
  }
}
