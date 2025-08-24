import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/bloc/admin_device_control_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDeviceControlConnectDevice extends StatelessWidget {
  const AdminDeviceControlConnectDevice({super.key});

  @override
  Widget build(BuildContext context) {
    final photoContr = BlocProvider.of<AdminPhotoEnrollBloc>(context);
    final deviceContr = BlocProvider.of<AdminDeviceControlBloc>(context);
    return Column(
      children: [
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Serial No. ",
                style: GoogleFonts.roboto(
                    fontWeight: FontWeight.bold, fontSize: 11.sp),
              ),
              BlocConsumer<AdminPhotoEnrollBloc, AdminPhotoEnrollState>(
                listener: (context, state) {
                  // if (state is AdminPhotoEnrollGotAllDeviceErrorState) {
                  //   AppConstants.customSnackBar(
                  //       ctx: context, msg: state.msg, isSuccess: false);
                  // }
                },
                builder: (context, state) {
                  return DropdownMenu(
                      width: .4.sw,
                      hintText: "Select Device",
                      inputDecorationTheme: InputDecorationTheme(
                          labelStyle: GoogleFonts.roboto(
                              fontSize: 10.sp, fontWeight: FontWeight.bold),
                          isDense: true,
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 16),
                          constraints:
                              BoxConstraints.tight(Size.fromHeight(40.h)),
                          fillColor: Colors.grey.withOpacity( 0.2),
                          filled: true,
                          border: InputBorder.none,
                          suffixIconColor: appColors.primaryColor
                          // border: OutlineInputBorder(
                          //   borderRadius: BorderRadius.circular(5.r),
                          // ),
                          ),
                      onSelected: (value) => deviceContr.add(
                          AdminDeviceControlDeviceSelectedEvent(data: value)),
                      controller: deviceContr.deviceController,
                      dropdownMenuEntries: photoContr.deviceList.isNotEmpty
                          ? List.generate(
                              photoContr.deviceList.length,
                              (index) {
                                final data = photoContr.deviceList[index];
                                return DropdownMenuEntry(
                                    value: data,
                                    label:
                                        "${data["Device_Name"]}- ${data["Device_SerialNo"]}");
                              },
                            )
                          : const [DropdownMenuEntry(value: "", label: "")]);
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.h),
                child: SizedBox(
                  height: 40.h,
                  child: ElevatedButton(
                      onPressed: () {
                        deviceContr
                            .add(AdminDeviceControlConnectClickedEvent());
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryColor,
                          shape: ContinuousRectangleBorder(
                              borderRadius: BorderRadius.circular(10.sp)),
                          fixedSize: Size(.30.sw, 55)),
                      child: BlocConsumer<AdminDeviceControlBloc,
                          AdminDeviceControlState>(
                        listener: (context, state) {
                          // if (state
                          //     is AdminDeviceControlDeviceNotSelectedState) {
                          //   AppConstants.customSnackBar(
                          //       ctx: context, msg: state.msg, isSuccess: false);
                          //   // } else if (state
                          //   //     is AdminDeviceControlDeviceConnectingErrorState) {
                          //   //   AppConstants.customSnackBar(
                          //   //       ctx: context, msg: state.msg, isSuccess: false);
                          // } else if (state
                          //     is AdminDeviceControlDeviceConnectingSuccessState) {
                          //   AppConstants.customSnackBar(
                          //       ctx: context, msg: state.msg, isSuccess: true);
                          // }
                        },
                        builder: (context, state) {
                          if (state
                              is AdminDeviceControlDeviceConnectingState) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            );
                          }
                          return Text(
                            "Connect",
                            style: GoogleFonts.roboto(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white),
                          );
                        },
                      )),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
      ],
    );
  }
}
