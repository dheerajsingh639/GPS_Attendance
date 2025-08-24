import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/holiday_master/holiday_master_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:biometrics/global/colors.dart';
import 'package:flutter/material.dart';

class HolidayMasterButton extends StatelessWidget {
  const HolidayMasterButton({super.key});

  @override
  Widget build(BuildContext context) {
    final holidayContr = BlocProvider.of<HolidayMasterBloc>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
            onPressed: () {
              holidayContr.add(HolidayMasterVariableClearedEvent());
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
              holidayContr.add(HolidayMasterSaveClickedEvent());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: appColors.primaryColor,
              fixedSize: Size(120.w, 40.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: BlocConsumer<HolidayMasterBloc, HolidayMasterState>(
              listener: (context, state) {
                if (state is HolidayMasterFieldErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is HolidayMasterSaveErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is HolidayMasterSaveSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                }
              },
              builder: (context, state) {
                if (state is HolidayMasterSavingState) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }
                return Text(
                  holidayContr.isEdit ? "Update" : 'Save',
                  style: TextStyle(color: Colors.white, fontSize: 16.sp),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
