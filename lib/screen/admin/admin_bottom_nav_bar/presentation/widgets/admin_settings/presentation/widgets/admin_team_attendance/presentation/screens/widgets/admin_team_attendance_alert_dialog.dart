import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/bloc/admin_team_attendance_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminTeamAttendanceAlertDialog extends StatelessWidget {
  const AdminTeamAttendanceAlertDialog({super.key, required this.empCode});
  final String empCode;

  @override
  Widget build(BuildContext context) {
    final teamAtteContr = BlocProvider.of<AdminTeamAttendanceBloc>(context);
    teamAtteContr.add(AdminTeamAttendanceRemarkClickedDemoEvent());
    return BlocConsumer<AdminTeamAttendanceBloc, AdminTeamAttendanceState>(
      listener: (context, state) {
        if (state is AdminTeamAttendanceRemarkClickedErrorState) {
          Navigator.of(context).pop();
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: false);
        }
      },
      builder: (context, state) {
        if (state is AdminTeamAttendanceAttendanceMarkedState) {
          return AlertDialog(
            title: Text(
              state.msg,
              style: GoogleFonts.roboto(fontSize: 15.sp),
            ),
            actions: [
              TextButton(
                  onPressed: () {
                    teamAtteContr
                        .add(AdminTeamAttendanceRemarkClickedDemoEvent());
                    Navigator.of(context).pop();
                  },
                  child: const Text("OK"))
            ],
          );
          // } else if (state is AdminTeamAttendanceGotLocationState) {
          //   return const Center(
          //     child: CircularProgressIndicator(),
          //   );
        }
        return AlertDialog(
            title: AppConstants.customTextField(
                hint: "Remark", controller: teamAtteContr.remarkController),
            actions: [
              state is AdminTeamAttendanceGettingLocationState
                  ? const Center(child: CircularProgressIndicator())
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text("Cancel"),
                        ),
                        TextButton(
                            onPressed: () {
                              teamAtteContr.add(
                                  AdminTeamAttendanceRemarkClickedEvent(
                                      empCode: empCode, ctx: context));
                            },
                            child: Text("OK")),
                      ],
                    )
            ]);
      },
    );
  }
}
 // if (state is AdminTeamAttendanceAttendanceMarkedState) {
                  //   return TextButton(
                  //       onPressed: () {
                  //         teamAtteContr
                  //             .add(AdminTeamAttendanceRemarkClickedDemoEvent());
                  //         Navigator.of(context).pop();
                  //       },
                  //       child: const Text("OK"));
                  // }