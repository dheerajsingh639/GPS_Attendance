import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaveMasterAddDefineLeave extends StatelessWidget {
  const LeaveMasterAddDefineLeave({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<LeaveMasterBloc>(context);
    return Column(
      children: [
        SizedBox(
          height: 20.h,
        ),
        Center(
          child: Text(
            "Define Leave details",
            style: GoogleFonts.roboto(
                fontWeight: FontWeight.w500, fontSize: 15.sp),
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Leave Code", controller: leaveContr.leaveCodeController),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Leave Type Name",
            controller: leaveContr.leaveNameController),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: DropdownMenu<String>(
              initialSelection: leaveContr.leaveTypeController.text,
              controller: leaveContr.leaveTypeController,
              width: double.infinity,
              label: const Text("Leave Types"),
              dropdownMenuEntries: List.generate(
                leaveContr.leaveTypes.length,
                (index) => DropdownMenuEntry(
                    value: leaveContr.leaveTypes[index],
                    label: leaveContr.leaveTypes[index]),
              )),
        ),
        SizedBox(
          height: 20.h,
        ),
      ],
    );
  }
}
