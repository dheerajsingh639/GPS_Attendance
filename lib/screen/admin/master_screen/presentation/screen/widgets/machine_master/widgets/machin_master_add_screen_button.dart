import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/machine_master/machine_master_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MachinMasterAddScreenButton extends StatelessWidget {
  const MachinMasterAddScreenButton({super.key});

  @override
  Widget build(BuildContext context) {
    final machineContr = BlocProvider.of<MachineMasterBloc>(context);

    return Padding(
      padding: EdgeInsets.all(10.w),
      child: BlocBuilder<MachineMasterBloc, MachineMasterState>(
        builder: (context, state) {
          if (state is MachineMasterSavingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                  onPressed: () {
                    machineContr.add(MachineMasterVariableClearEvent());
                  },
                  style: ButtonStyle(
                      fixedSize: WidgetStatePropertyAll(
                        Size(120.w, 40.h),
                      ),
                      backgroundColor:
                          const WidgetStatePropertyAll(Colors.white),
                      shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                          side: const BorderSide(),
                          borderRadius: BorderRadius.circular(10)))),
                  child: Text(
                    'Reset',
                    style: GoogleFonts.roboto(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500),
                  )),
              SizedBox(
                width: 10.h,
              ),
              ElevatedButton(
                  onPressed: () {
                    machineContr.add(MachineMasterSaveClickedEvent());
                  },
                  style: ButtonStyle(
                      fixedSize: WidgetStatePropertyAll(
                        Size(120.w, 40.h),
                      ),
                      backgroundColor: const WidgetStatePropertyAll(
                        appColors.primaryColor,
                      ),
                      shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)))),
                  child: Text(
                    machineContr.isEdit ? "Update" : 'Save',
                    style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500),
                  )),
            ],
          );
        },
      ),
    );
  }
}
