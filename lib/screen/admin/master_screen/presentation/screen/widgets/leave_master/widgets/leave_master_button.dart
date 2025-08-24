import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LeaveMasterButton extends StatelessWidget {
  const LeaveMasterButton({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<LeaveMasterBloc>(context);

    return Column(
      children: [
        SizedBox(height: 30.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: () {
                  leaveContr.add(LeaveMasterClearVariableEvent());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.grey),
                  fixedSize: Size(120.w, 40.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  'Reset',
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                ),
              ),
              SizedBox(width: 10.w),
              ElevatedButton(
                onPressed: () {
                  leaveContr.add(LeaveMasterSaveClickedEvent());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.primaryColor,
                  fixedSize: Size(120.w, 40.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: BlocConsumer<LeaveMasterBloc, LeaveMasterState>(
                  listener: (context, state) {
                    if (state is LeaveMasterFieldErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    } else if (state is LeaveMasterSaveErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    } else if (state is LeaveMasterSaveSuccessState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: true);
                      Navigator.of(context).pop();
                    }
                  },
                  builder: (context, state) {
                    if (state is LeaveMasterSavingState) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    return Text(
                      leaveContr.isEdit ? "Update" : 'Save',
                      style: TextStyle(color: Colors.white, fontSize: 16.sp),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 40.h),
      ],
    );
  }
}
