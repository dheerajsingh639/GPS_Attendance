import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/bloc/admin_home_screen_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_state.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/employee_master/widgets/add_employee_first_part.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/employee_master/widgets/add_employee_second_part.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/employee_master/widgets/add_employee_third_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmployeeEditScreen extends StatelessWidget {
  const EmployeeEditScreen({super.key, required this.isHome});
  final bool isHome;
  @override
  Widget build(BuildContext context) {
    final employeeContr = BlocProvider.of<EmployeeMasterBloc>(context);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppConstants.customAppBar(
            ctx: context,
            isToHome: isHome,
            title: "${context.watch<EmployeeMasterBloc>().isEdit ? "Edit" : "Add"} Employee"),
        body: SingleChildScrollView(
          child: BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
            builder: (context, state) {
              return Column(children: [
                
                const AddEmployeeFirstPart(),
                const AddEmployeeSecondPart(),
                const AddEmployeeThirdPart(),

                Padding(
                  padding: EdgeInsets.only(right: 10.0.h),
                  child:
                      Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                    ElevatedButton(
                      onPressed: () {
                        employeeContr.add(EmployeeMasterClearVariableEvent());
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
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(width: 50.w),
                    ElevatedButton(
                        onPressed: () {
                          employeeContr.add(EmployeeMasterSaveClickedEvent());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryColor,
                          fixedSize: Size(120.w, 40.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        child: BlocConsumer<EmployeeMasterBloc,
                            EmployeeMasterState>(
                          listener: (context, state) {
                            if (state is EmployeeMasterFieldErrorState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false);
                            } else if (state is EmployeeMasterSaveErrorState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false);
                            } else if (state
                                is EmployeeMasterSaveSuccessState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: true);
                              BlocProvider.of<AdminHomeScreenBloc>(context)
                                  .add(AdminHomeScreenGetEmployeesCountEvent());
                              Navigator.of(context).pop();
                            } else if (state
                                is EmployeeMasterGotProfileErrorState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: true);
                              Navigator.of(context).pop();
                            }
                          },
                          builder: (context, state) {
                            return state is EmployeeMasterSavingState
                                ? const CircularProgressIndicator(
                                    color: Colors.white)
                                : Text(
                                    employeeContr.isEdit ? "Update" : 'Save',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500),
                                  );
                          },
                        ))
                  ]),
                ),
                SizedBox(height: 40.h),
              ]);
            },
          ),
        ));
  }
}
