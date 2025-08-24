import 'package:biometrics/screen/admin/admin_device_control/presentation/bloc/admin_device_control_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDeviceControlMsgBox extends StatelessWidget {
  const AdminDeviceControlMsgBox({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceContr = BlocProvider.of<AdminDeviceControlBloc>(context);

    return Column(
      children: [
        SizedBox(
          height: 10.h,
        ),
        BlocBuilder<AdminDeviceControlBloc, AdminDeviceControlState>(
          builder: (context, state) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 10.h),
              padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.h),
              width: double.infinity,
              decoration: BoxDecoration(
                  color: deviceContr.isAlertSuccess != null
                      ? deviceContr.isAlertSuccess!
                          ? Colors.green
                          : Colors.red
                      : Colors.grey,
                  borderRadius: BorderRadius.circular(5.r)),
              child: Center(
                  child: Text(
                deviceContr.alertMessage,
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              )),
            );
          },
        ),
        SizedBox(
          height: 10.h,
        )
      ],
    );
  }
}
