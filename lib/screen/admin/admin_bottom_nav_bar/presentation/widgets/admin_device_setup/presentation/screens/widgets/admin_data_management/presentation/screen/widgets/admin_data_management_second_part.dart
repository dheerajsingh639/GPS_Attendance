import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/widgets/admin_process_data_button.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/bloc/admin_device_control_bloc.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/screens/admin_device_control.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/widgets/admin_data_management_download_data.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/widgets/admin_data_management_open_gate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminDataManagementSecondPart extends StatelessWidget {
  const AdminDataManagementSecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 40.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Row(
                children: [
                  const AdminDataManagementDownloadData(),
                  SizedBox(
                    width: 15.w,
                  ),
                  const AdminDataManagementOpenGate()
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Row(
            children: [
              Expanded(
                child: AppConstants.customSingleButtons(
                    onPressed: () =>
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (context) => AdminDeviceControlBloc(),
                            child: const AdminDeviceControl(),
                          ),
                        )),
                    hint: "Device Controls"),
              )
            ],
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 08.w),
          child: const AdminDataProccessDataButton(),
        )
      ],
    );
  }
}
