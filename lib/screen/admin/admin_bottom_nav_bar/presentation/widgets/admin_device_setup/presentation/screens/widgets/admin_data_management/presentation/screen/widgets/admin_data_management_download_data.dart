import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/bloc/admin_data_management_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/screen/widgets/admin_data_view_attendence.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDataManagementDownloadData extends StatelessWidget {
  const AdminDataManagementDownloadData({super.key});

  @override
  Widget build(BuildContext context) {
    final dataContr = BlocProvider.of<AdminDataManagementBloc>(context);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (dataContr.isSuccess) {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10.r),
                    topRight: Radius.circular(10.r),
                  )),
                  height: 250.h,
                  child: Scaffold(
                    body: Column(
                      children: [
                        SizedBox(
                          height: 40.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                                child: AppConstants.customTextField(
                                    hint: "From Date",
                                    isReadOnly: true,
                                    onTap: () async {
                                      final picked = await showDatePicker(
                                          context: context,
                                          initialEntryMode:
                                              DatePickerEntryMode.calendarOnly,
                                          firstDate: DateTime(2024),
                                          lastDate: DateTime.now());
                                      if (picked != null) {
                                        dataContr.add(
                                            AdminDataManagementDatePickedEvent(
                                                date: picked, index: 1));
                                      }
                                    },
                                    controller: dataContr.fromDateController)),
                            Expanded(
                                child: AppConstants.customTextField(
                                    hint: "To Date",
                                    isReadOnly: true,
                                    onTap: () async {
                                      final picked = await showDatePicker(
                                          context: context,
                                          initialEntryMode:
                                              DatePickerEntryMode.calendarOnly,
                                          firstDate: DateTime(2024),
                                          lastDate: DateTime.now());
                                      if (picked != null) {
                                        dataContr.add(
                                            AdminDataManagementDatePickedEvent(
                                                date: picked, index: 2));
                                      }
                                    },
                                    controller: dataContr.toDateController)),
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        BlocConsumer<AdminDataManagementBloc,
                            AdminDataManagementState>(
                          listener: (context, state) {
                            if (state is AdminDataManagementDateErrorState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false);
                            } else if (state
                                is AdminDataManagementDownloadDataErrorState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: false);
                              Navigator.of(context).pop();
                            } else if (state
                                is AdminDataManagementDownloadDataSuccessState) {
                              AppConstants.customSnackBar(
                                  ctx: context,
                                  msg: state.msg,
                                  isSuccess: true);

                              Navigator.of(context).pop();
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    const AdminDataViewAttendence(),
                              ));
                            }
                          },
                          builder: (context, state) {
                            if (state
                                is AdminDataManagementDownloadingDataState) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            return AppConstants.customSingleButtons(
                                onPressed: () {
                                  dataContr.add(
                                      AdminDataManagementDownloadDataClickedEvent());
                                },
                                hint: "Submit",
                                width: 330.w);
                          },
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
        child: Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          // width: 170.w,
          decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.r)),
          child: Center(
            child: Text(
              "Download Data",
              style: GoogleFonts.roboto(),
            ),
          ),
        ),
      ),
    );
  }
}
