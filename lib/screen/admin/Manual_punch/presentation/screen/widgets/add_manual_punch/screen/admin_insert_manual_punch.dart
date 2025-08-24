import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/Manual_punch/presentation/bloc/admin_manual_punch_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminInsertManualPunch extends StatelessWidget {
  const AdminInsertManualPunch({super.key});

  @override
  Widget build(BuildContext context) {
    final manualContr = BlocProvider.of<AdminManualPunchBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Insert Manual Punch"),
      body: Column(
        children: [
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: AppConstants.customTextField(
                hint: "Selected Employee ",
                controller: manualContr.employeeIdCotroller,
                isReadOnly: true),
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: AppConstants.customTextField(
                hint: "Select Date",
                onTap: () async {
                  final picked = await showDialog(
                    context: context,
                    builder: (context) => DatePickerDialog(
                        initialEntryMode: DatePickerEntryMode.calendarOnly,
                        firstDate: DateTime(DateTime.now().year),
                        lastDate: DateTime.now()),
                  );
                  if (picked != null) {
                    manualContr.add(AdminManualPunchInsertPunchDateClickedEvent(
                        date: picked));
                  }
                },
                suffix: Icon(Icons.calendar_month),
                suffixConstraints: const BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
                controller: manualContr.dateSelectedCotroller,
                isReadOnly: true),
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Row(
              children: [
                Expanded(
                  child: AppConstants.customTextField(
                      label: "In Time",
                      hint: "HH:MM",
                      controller: manualContr.timeInController,
                      onTap: () async {
                        final picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(hour: 0, minute: 0));
                        if (picked != null) {
                          manualContr.add(
                              AdminManualPunchInsertPunchTimeClickedEvent(
                                  num: 1,
                                  time: "${picked.hour}:${picked.minute}"));
                        }
                      },
                      isReadOnly: true),
                ),
                SizedBox(
                  height: 10.w,
                ),
                Expanded(
                  child: AppConstants.customTextField(
                      label: "Out Time",
                      hint: "HH:MM",
                      controller: manualContr.timeOutController,
                      onTap: () async {
                        final picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(hour: 0, minute: 0));
                        if (picked != null) {
                          manualContr.add(
                              AdminManualPunchInsertPunchTimeClickedEvent(
                                  num: 2,
                                  time: "${picked.hour}:${picked.minute}"));
                        }
                      },
                      isReadOnly: true),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          BlocConsumer<AdminManualPunchBloc, AdminManualPunchState>(
            listener: (context, state) {
              if (state is AdminManualPunchPunchFieldErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
              if (state is AdminManualPunchPunchSaveErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
              if (state is AdminManualPunchPunchSaveSuccessState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: true);
                Navigator.of(context).pop();
              }
            },
            builder: (context, state) {
              if (state is AdminManualPunchPunchSavingState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return AppConstants.customSingleButtons(
                  onPressed: () {
                    manualContr.add(AdminManualPunchInsertPunchClickedEvent());
                  },
                  width: 380.w,
                  hint: "Insert Punch");
            },
          )
        ],
      ),
    );
  }
}
