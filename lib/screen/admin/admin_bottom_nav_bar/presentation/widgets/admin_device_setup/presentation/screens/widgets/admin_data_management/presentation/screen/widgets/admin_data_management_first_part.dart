import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/bloc/admin_data_management_bloc.dart';
import 'package:flutter/material.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_enroll_user_from_photo/presentation/bloc/admin_photo_enroll_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminDataManagementFirstPart extends StatelessWidget {
  const AdminDataManagementFirstPart({super.key});

  @override
  Widget build(BuildContext context) {
    final dataContr = BlocProvider.of<AdminDataManagementBloc>(context);
    dataContr.add(AdminDataManagementClearAllEvent());
    final photoContr = BlocProvider.of<AdminPhotoEnrollBloc>(context);
    return Column(
      children: [
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50.h,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              // width: 170.w,
              decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10.r)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Status",
                    style: GoogleFonts.roboto(),
                  ),
                  SizedBox(
                    width: 35.w,
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 150.w,
                    ),
                    child: BlocBuilder<AdminDataManagementBloc,
                        AdminDataManagementState>(
                      builder: (context, state) {
                        return Text(
                          dataContr.status,
                          style: GoogleFonts.roboto(
                              color: dataContr.isSuccess
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.w500),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Text(
                "Serial No. ",
                style: GoogleFonts.roboto(),
              ),
              SizedBox(
                width: 20.w,
              ),
              BlocConsumer<AdminPhotoEnrollBloc, AdminPhotoEnrollState>(
                listener: (context, state) {
                  if (state is AdminPhotoEnrollGotAllDeviceErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  }
                },
                builder: (context, state) {
                  return DropdownMenu(
                      width: 200.w,
                      hintText: "Select Device",
                      onSelected: (value) => dataContr.add(
                          AdminDataManagementDeviceSelectedEvent(data: value)),
                      controller: dataContr.deviceController,
                      // inputDecorationTheme: InputDecorationTheme(),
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
              )
            ],
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child:
              BlocConsumer<AdminDataManagementBloc, AdminDataManagementState>(
            listener: (context, state) {
              if (state is AdminDataManagementDeviceNotSelectedState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              } else if (state is AdminDataManagementDeviceConnectErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            },
            builder: (context, state) {
              if (state is AdminDataManagementConnectingState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return AppConstants.customSingleButtons(
                  onPressed: () {
                    dataContr.add(AdminDataManagementConnectClickedEvent());
                  },
                  hint: "Connect",
                  width: 330.w);
            },
          ),
        )
      ],
    );
  }
}
