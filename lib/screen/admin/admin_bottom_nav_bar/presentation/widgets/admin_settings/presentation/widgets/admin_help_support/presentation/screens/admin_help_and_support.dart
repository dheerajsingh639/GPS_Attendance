import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/bloc/admin_settings_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminHelpAndSupport extends StatelessWidget {
  const AdminHelpAndSupport({super.key});

  @override
  Widget build(BuildContext context) {
    final settingContr = BlocProvider.of<AdminSettingsBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Help and Support"),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            spacing: 10.h,
            children: [
              AppConstants.customSingleButtons(
                  onPressed: () {
                    settingContr.add(AdminSettingsContactByEmailClickedEvent());
                  },
                  hint: "helpline@realtimebiometrics.com"),
              AppConstants.customSingleButtons(
                  onPressed: () {
                    settingContr.add(AdminSettingsContactByPhoneClickedEvent());
                  },
                  hint: "+918860606565"),
            ],
          ),
        ],
      ),
    );
  }
}
