import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/bloc/admin_data_management_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminDataProccessDataButton extends StatelessWidget {
  const AdminDataProccessDataButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dataContr = BlocProvider.of<AdminDataManagementBloc>(context);

    return AppConstants.customSingleButtons(
        onPressed: () {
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
                                              date: picked, index: 3));
                                    }
                                  },
                                  controller:
                                      dataContr.proceesDataFromDateController)),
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
                                              date: picked, index: 4));
                                    }
                                  },
                                  controller:
                                      dataContr.proceesDataToDateController)),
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
                                ctx: context, msg: state.msg, isSuccess: false);
                          } else if (state
                              is AdminDataManagementProcessingDataErrorState) {
                            AppConstants.customSnackBar(
                                ctx: context, msg: state.msg, isSuccess: false);
                            Navigator.of(context).pop();
                          } else if (state
                              is AdminDataManagementProcessingDataSuccessState) {
                            AppConstants.customSnackBar(
                                ctx: context, msg: state.msg, isSuccess: true);
                            Navigator.of(context).pop();
                          }
                        },
                        builder: (context, state) {
                          if (state is AdminDataManagementProcessingDataState) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return AppConstants.customSingleButtons(
                              onPressed: () {
                                dataContr.add(
                                    AdminDataManagementProcessDataClickedEvent());
                              },
                              hint: "Submit",
                              width: 329.w);
                        },
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
        hint: "Process Data",
        width: 370.w);
  }
}
