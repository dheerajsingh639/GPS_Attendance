import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddOfficeTimeButton extends StatelessWidget {
  const AddOfficeTimeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final officeContr = BlocProvider.of<OfficeTimePolicyBloc>(context);

    return Column(
      children: [
        SizedBox(height: 30.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: () {
                  officeContr.add(OfficeTimePolicyClearVariableEvent());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(),
                  fixedSize: Size(120.w, 40.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  'Reset',
                  style: TextStyle(color: Colors.black, fontSize: 12.sp),
                ),
              ),
              SizedBox(width: 10.w),
              ElevatedButton(
                onPressed: () {
                  officeContr.add(OfficeTimePolicySaveClickedEvent());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.primaryColor,
                  fixedSize: Size(120.w, 40.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child:
                    BlocConsumer<OfficeTimePolicyBloc, OfficeTimePolicyState>(
                  listener: (context, state) {
                    if (state is OfficeTimePolicyFieldErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    } else if (state is OfficeTimePolicySaveErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    } else if (state is OfficeTimePolicySaveSuccessState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: true);
                      Navigator.of(context).pop();
                    }
                  },
                  builder: (context, state) {
                    if (state is OfficeTimePolicySavingState) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    return Text(
                      officeContr.isEdit ? "Update" : 'Save',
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
