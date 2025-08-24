import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AbsentShiftMaster extends StatelessWidget {
  const AbsentShiftMaster({super.key});

  @override
  Widget build(BuildContext context) {
    final shiftContr = BlocProvider.of<ShiftMasterBloc>(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Mark as Absent as weekly Off as ",
          style:
              GoogleFonts.roboto(fontWeight: FontWeight.w500, fontSize: 15.sp),
        ),
        SizedBox(height: 20.h),
        BlocBuilder<ShiftMasterBloc, ShiftMasterState>(
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  children: [
                    Checkbox(
                        value: shiftContr.isAAA,
                        onChanged: (value) {
                          shiftContr.add(
                              ShiftMasterChechBoxChangedEvent(toChange: 6));
                        }),
                    const Text("AAA")
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                        value: shiftContr.isLwol,
                        onChanged: (value) {
                          shiftContr.add(
                              ShiftMasterChechBoxChangedEvent(toChange: 7));
                        }),
                    const Text("L-WO-L")
                  ],
                ),
              ],
            );
          },
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocBuilder<ShiftMasterBloc, ShiftMasterState>(
            builder: (context, state) {
              return DropdownMenu<String>(
                controller: shiftContr.singlePunchPolicyController,
                label: const Text("Single Punch Policy"),
                width: double.infinity,
                dropdownMenuEntries: List.generate(
                  shiftContr.singlePunchPolicy.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.singlePunchPolicy.keys
                            .elementAt(index)),
                        label: (shiftContr.singlePunchPolicy.keys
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
