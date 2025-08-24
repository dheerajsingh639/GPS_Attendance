import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RemoveDuplicatePunchShiftMaster extends StatelessWidget {
  const RemoveDuplicatePunchShiftMaster({super.key});

  @override
  Widget build(BuildContext context) {
    final shiftContr = BlocProvider.of<ShiftMasterBloc>(context);

    return Column(
      children: [
        Text(
          "Remove Duplicate Punch ",
          style:
              GoogleFonts.roboto(fontWeight: FontWeight.w500, fontSize: 15.sp),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocBuilder<ShiftMasterBloc, ShiftMasterState>(
            builder: (context, state) {
              return DropdownMenu<String>(
                controller: shiftContr.otCalculationController,
                label: const Text("OT Calculation"),
                width: double.infinity,
                dropdownMenuEntries: List.generate(
                  shiftContr.otCalculationList.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.otCalculationList.keys
                            .elementAt(index)),
                        label: (shiftContr.otCalculationList.keys
                            .elementAt(index)));
                  },
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocBuilder<ShiftMasterBloc, ShiftMasterState>(
            builder: (context, state) {
              return DropdownMenu<String>(
                controller: shiftContr.workingCalculationController,
                label: const Text("Working Calculation"),
                width: double.infinity,
                dropdownMenuEntries: List.generate(
                  shiftContr.workingCalculationList.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.workingCalculationList.keys
                            .elementAt(index)),
                        label: (shiftContr.workingCalculationList.keys
                            .elementAt(index)));
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
