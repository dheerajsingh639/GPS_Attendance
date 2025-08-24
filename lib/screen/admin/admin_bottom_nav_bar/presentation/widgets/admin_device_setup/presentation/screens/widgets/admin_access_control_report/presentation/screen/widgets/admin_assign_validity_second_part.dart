import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/bloc/admin_access_control_report_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminAssignValiditySecondPart extends StatelessWidget {
  const AdminAssignValiditySecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    final accessContr = BlocProvider.of<AdminAccessControlReportBloc>(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: BlocBuilder<AdminAccessControlReportBloc,
          AdminAccessControlReportState>(
        builder: (context, state) {
          return Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 80.w,
                    child: Text(
                      "validity Start",
                      style: GoogleFonts.roboto(),
                    ),
                  ),
                  Expanded(
                      child: AppConstants.customTextField(
                    hint: "Validity Start",
                    controller: accessContr.validityStartController,
                    isReadOnly: true,
                    onTap: accessContr.isSuccess
                        ? () => accessContr.datePicker(context, 1)
                        : null,
                  ))
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 80.w,
                    child: Text(
                      "validity End",
                      style: GoogleFonts.roboto(),
                    ),
                  ),
                  Expanded(
                      child: AppConstants.customTextField(
                    hint: "Validity End",
                    controller: accessContr.validityEndController,
                    isReadOnly: true,
                    onTap: accessContr.isSuccess
                        ? () => accessContr.datePicker(context, 2)
                        : null,
                  ))
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
