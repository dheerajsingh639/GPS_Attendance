import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_remote_enroll/presentation/bloc/admin_remote_enroll_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminRemoteEnrollSecondPart extends StatelessWidget {
  const AdminRemoteEnrollSecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    final remoteContr = BlocProvider.of<AdminRemoteEnrollBloc>(context);
    return Column(
      children: [
        BlocConsumer<AdminRemoteEnrollBloc, AdminRemoteEnrollState>(
          listener: (context, state) {
            if (state is AdminRemoteEnrollFieldSecondPartErrorState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: false);
            } else if (state is AdminRemoteEnrollRemoteConnectErrorState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: false);
            } else if (state is AdminRemoteEnrollRemoteConnectSuccessState) {
              AppConstants.customSnackBar(
                  ctx: context, msg: state.msg, isSuccess: true);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: Column(
                children: [
                  SizedBox(
                    height: 40.h,
                  ),
                  AppConstants.customTextField(
                      hint: "User Name",
                      controller: remoteContr.userNameController,
                      isReadOnly: !remoteContr.isSuccess),
                  SizedBox(
                    height: 20.h,
                  ),
                  AppConstants.customTextField(
                      hint: "User ID",
                      controller: remoteContr.userIdController,
                      isReadOnly: !remoteContr.isSuccess,
                      isNumberOnly: true),
                  SizedBox(
                    height: 20.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.h),
                    child: DropdownMenu(
                        width: double.infinity,
                        hintText: "backup No.",
                        enabled: remoteContr.isSuccess,
                        controller: remoteContr.backupNoController,
                        dropdownMenuEntries: List.generate(
                          remoteContr.backupNo.length,
                          (index) {
                            final data =
                                remoteContr.backupNo.entries.elementAt(index);
                            return DropdownMenuEntry(
                                value: data.value, label: data.value);
                          },
                        )),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.h),
                    child: DropdownMenu(
                        width: double.infinity,
                        hintText: "User Type",
                        enabled: remoteContr.isSuccess,
                        controller: remoteContr.userTypeController,
                        dropdownMenuEntries: List.generate(
                          remoteContr.userType.length,
                          (index) {
                            final data = remoteContr.userType[index];
                            return DropdownMenuEntry(value: data, label: data);
                          },
                        )),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                ],
              ),
            );
          },
        ),
        BlocBuilder<AdminRemoteEnrollBloc, AdminRemoteEnrollState>(
          builder: (context, state) {
            if (state is AdminRemoteEnrollRemoteConnectingState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return AppConstants.customSingleButtons(
                onPressed: () {
                  remoteContr.add(AdminRemoteEnrollCommandClickedEvent());
                },
                hint: "Send Command",
                width: 370.w,
                isEnabled: remoteContr.isSuccess);
          },
        )
      ],
    );
  }
}
