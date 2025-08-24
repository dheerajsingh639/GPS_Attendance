import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaveMasterAddSummary extends StatelessWidget {
  const LeaveMasterAddSummary({super.key});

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
            "Holidays And Weekly Off Summary",
            style: GoogleFonts.roboto(
                fontWeight: FontWeight.w500, fontSize: 15.sp),
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        BlocBuilder<LeaveMasterBloc, LeaveMasterState>(
          builder: (context, state) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildCheckBox(leaveContr, "Weekly Off Include",
                        leaveContr.isWeeklyOff, 1),
                    buildCheckBox(leaveContr, "Holiday Include",
                        leaveContr.isHolidayInclude, 2),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildCheckBox(
                        leaveContr, "Paid Leave", leaveContr.isPaidLeave, 3),
                    buildCheckBox(leaveContr, "Is Leave Carry Forward",
                        leaveContr.isCarryForward, 4),
                  ],
                ),
              ],
            );
          },
        )
      ],
    );
  }

  /// Helper widget
  Widget buildCheckBox(
      dynamic leaveContr, String label, bool value, int number) {
    return Flexible(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: value,
            onChanged: (_) => leaveContr.add(
              LeaveMasterCheckBoxChangedEvent(number: number),
            ),
          ),
          Flexible(
            child: Text(
              label,
              style: GoogleFonts.roboto(fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
