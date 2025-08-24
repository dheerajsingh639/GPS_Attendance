import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/bloc/admin_access_control_report_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminAssignValidityButton extends StatelessWidget {
  const AdminAssignValidityButton({super.key});

  @override
  Widget build(BuildContext context) {
    final accessContr = BlocProvider.of<AdminAccessControlReportBloc>(context);

    return Padding(
      padding: EdgeInsets.only(right: 30.h, left: 30.h, top: 40.h),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 80.w,
              ),
              BlocBuilder<AdminAccessControlReportBloc,
                  AdminAccessControlReportState>(
                builder: (context, state) {
                  return Expanded(
                    child: ElevatedButton(
                        onPressed: accessContr.isSuccess
                            ? () {
                                accessContr
                                    .add(AdminAccessControlSaveClickedEvent());
                                // AdminAccessControlSaveClickedEvent
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: appColors.primaryColor,
                            shape: ContinuousRectangleBorder(
                                borderRadius: BorderRadius.circular(10.sp)),
                            fixedSize: Size(.5.sw, 40.h)),
                        child: state is AdminAccessControlSavingState
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'Update',
                                style: GoogleFonts.roboto(color: Colors.white),
                              )),
                  );
                },
              )
            ],
          ),
        ],
      ),
    );
  }
}
