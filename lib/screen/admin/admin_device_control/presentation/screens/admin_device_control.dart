import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/screens/widgets/admin_device_control_connect.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/screens/widgets/admin_device_control_data_table.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/screens/widgets/admin_device_control_msg_box.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/screens/widgets/admin_device_control_search_row.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/screens/widgets/admin_device_control_user_list.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminDeviceControl extends StatelessWidget {
  const AdminDeviceControl({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Device Control"),
      body: ListView(
        // spacing: 15.h,
        children: const [
          AdminDeviceControlConnectDevice(),
          AdminDeviceControlUserList(),
          AdminDeviceControlSearchRow(),
          AdminDeviceControlMsgBox(),
          AdminDeviceControlDataTable(),
        ],
      ),
    );
  }
}
