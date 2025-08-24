import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/bloc/admin_device_control_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDeviceControlUserList extends StatelessWidget {
  const AdminDeviceControlUserList({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceContr = BlocProvider.of<AdminDeviceControlBloc>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 9.w),
      child: Row(
        children: [
          Container(
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(5.r)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Status",
                  style: GoogleFonts.roboto(
                      fontSize: 10.sp, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 7.w,
                ),
                ConstrainedBox(
                  constraints:
                      BoxConstraints(maxWidth: .23.sw, minWidth: .23.sw),
                  child: BlocBuilder<AdminDeviceControlBloc,
                      AdminDeviceControlState>(
                    builder: (context, state) {
                      return Text(
                        deviceContr.status,
                        textScaleFactor: 1,
                        textAlign: TextAlign.end,
                        style: GoogleFonts.roboto(
                            fontSize: 10.sp,
                            color: deviceContr.isSuccess
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.bold),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
          SizedBox(width: 5.w),
          BlocConsumer<AdminDeviceControlBloc, AdminDeviceControlState>(
            listener: (context, state) {
              // if (state is AdminPhotoEnrollGotAllDeviceErrorState) {
              //   AppConstants.customSnackBar(
              //       ctx: context, msg: state.msg, isSuccess: false);
              // }
            },
            builder: (context, state) {
              return DropdownMenu(
                  width: .318.sw,
                  hintText: "User List",
                  enabled: deviceContr.isSuccess,
                  onSelected: (value) =>
                      deviceContr.add(AdminDeviceControlUserChangedEvent()),
                  controller: deviceContr.userController,
                  inputDecorationTheme: InputDecorationTheme(
                      isDense: true,
                      labelStyle: GoogleFonts.roboto(
                          fontSize: 12.sp, fontWeight: FontWeight.bold),
                      fillColor: Colors.grey.withOpacity(0.2),
                      filled: true,
                      suffixIconColor: appColors.primaryColor,
                      hintStyle: GoogleFonts.roboto(
                          fontSize: 12.sp, fontWeight: FontWeight.bold),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
                      constraints: BoxConstraints.tight(Size.fromHeight(40.h)),
                      border: InputBorder.none
                      // border: OutlineInputBorder(
                      //   borderRadius: BorderRadius.circular(5.r),
                      // ),
                      ),
                  dropdownMenuEntries: deviceContr.userList.isNotEmpty
                      ? List.generate(
                          deviceContr.userList.length,
                          (index) {
                            final data = deviceContr.userList[index];
                            return DropdownMenuEntry(
                                value: data, label: "${data["user_id"]}");
                          },
                        )
                      : const [
                          DropdownMenuEntry(value: "No Data", label: "No Data")
                        ]);
            },
          ),
          const SizedBox(width: 5),
          BlocConsumer<AdminDeviceControlBloc, AdminDeviceControlState>(
            listener: (context, state) {
              // if (state is AdminDeviceControlGotUserErrorState) {
              //   AppConstants.customSnackBar(
              //       ctx: context, msg: state.msg, isSuccess: false);
              // }
            },
            builder: (context, state) {
              return SizedBox(
                height: 40.h,
                width: 80.w,
                child: ElevatedButton(
                    onPressed: deviceContr.isSuccess
                        ? () {
                            deviceContr
                                .add(AdminDeviceControlGetUserClickedEvent());
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.all(0),
                        shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(5.r))),
                    child: state is AdminDeviceControlGettingUserState
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            "Get User List",
                            style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500),
                          )),
              );
            },
          )
        ],
      ),
    );
  }
}
