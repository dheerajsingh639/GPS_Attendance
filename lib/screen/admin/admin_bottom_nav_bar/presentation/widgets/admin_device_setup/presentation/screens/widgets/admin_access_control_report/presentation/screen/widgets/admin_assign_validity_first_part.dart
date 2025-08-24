import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/bloc/admin_access_control_report_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminAssignValidityFirstPart extends StatelessWidget {
  const AdminAssignValidityFirstPart({super.key});

  @override
  Widget build(BuildContext context) {
    final accessContr = BlocProvider.of<AdminAccessControlReportBloc>(context);
    return Column(
      children: [
        SizedBox(
          height: 10.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: 40.h,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              // width: 170.w,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.2),
              ),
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
                  BlocConsumer<AdminAccessControlReportBloc,
                      AdminAccessControlReportState>(
                    listener: (context, state) {
                      if (state
                          is AdminAccessControlReportDeviceConnectErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      } else if (state
                          is AdminAccessControlReportDeviceConnectSuccessState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: true);
                      } else if (state is AdminAccessControlSaveErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      } else if (state is AdminAccessControlSaveSuccessState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: true);
                        Navigator.of(context).pop();
                      }
                    },
                    builder: (context, state) {
                      return ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: 150.w,
                          ),
                          child: Text(
                            accessContr.status,
                            style: GoogleFonts.roboto(
                                color: accessContr.isSuccess
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.w500),
                          ));
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40.h,
              child: ElevatedButton(
                onPressed: () {
                  accessContr.add(AdminAccessControlConnectClickedEvent());
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryColor,
                    shape: ContinuousRectangleBorder(
                        borderRadius: BorderRadius.circular(10.sp)),
                    fixedSize: Size(.30.sw, 40.h)),
                child: BlocBuilder<AdminAccessControlReportBloc,
                    AdminAccessControlReportState>(
                  builder: (context, state) {
                    return state
                            is AdminAccessControlReportDeviceConnectingState
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Connect',
                            style: GoogleFonts.roboto(color: Colors.white),
                          );
                  },
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 80.w,
                    child: Text(
                      "Serial No. ",
                      style: GoogleFonts.roboto(),
                    ),
                  ),
                  BlocBuilder<AdminAccessControlReportBloc,
                      AdminAccessControlReportState>(
                    builder: (context, state) {
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: DropdownMenu(
                              width: double.infinity,
                              hintText: "Select Device",
                              onSelected: (value) => accessContr.add(
                                  AdminAccessControlReportDeviceSelectedEvent(
                                      device: value)),
                              controller: accessContr.deviceController,
                              inputDecorationTheme: InputDecorationTheme(
                                  labelStyle: GoogleFonts.roboto(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.bold),
                                  isDense: true,
                                  border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  suffixIconColor: appColors.primaryColor),
                              dropdownMenuEntries: accessContr
                                      .deviceList.isNotEmpty
                                  ? List.generate(
                                      accessContr.deviceList.length,
                                      (index) {
                                        final data =
                                            accessContr.deviceList[index];
                                        return DropdownMenuEntry(
                                            value: data,
                                            label:
                                                "${data["Device_Name"]}- ${data["Device_SerialNo"]}");
                                      },
                                    )
                                  : const [
                                      DropdownMenuEntry(value: "", label: "")
                                    ]),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 80.w,
                    child: Text(
                      "Emp Name",
                      style: GoogleFonts.roboto(),
                    ),
                  ),
                  Expanded(
                      child: AppConstants.customTextField(
                          hint: "Employee Name",
                          controller: accessContr.empNameController,
                          isReadOnly: true))
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 80.w,
                    child: Text(
                      "Card No. ",
                      style: GoogleFonts.roboto(),
                    ),
                  ),
                  Expanded(
                      child: AppConstants.customTextField(
                          hint: "Card No.",
                          controller: accessContr.empCodeController,
                          isReadOnly: true))
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
