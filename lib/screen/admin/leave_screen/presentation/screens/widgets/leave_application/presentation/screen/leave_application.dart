import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/bloc/admin_leave_bloc.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/screens/widgets/leave_application/presentation/widgets/admin_leave_view_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class LeaveApplication extends StatelessWidget {
  const LeaveApplication({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<AdminLeaveBloc>(context);
    leaveContr
      ..add(AdminLeaveGetAllEmployeeEvent())
      ..add(AdminLeaveGetAllLeaveTypeEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Leave Application"),
      body: ListView(
        children: [
          SizedBox(
            height: 20.h,
          ),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: BlocBuilder<AdminLeaveBloc, AdminLeaveState>(
                  builder: (context, state) {
                    return DropdownMenu(
                        label: const Text("Employee Name"),
                        inputDecorationTheme: InputDecorationTheme(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10))),
                        width: double.infinity,
                        controller: leaveContr.employeeNameController,
                        dropdownMenuEntries: leaveContr.employeeList.isNotEmpty
                            ? List.generate(
                                leaveContr.employeeList.length,
                                (index) {
                                  final data = leaveContr.employeeList[index];
                                  return DropdownMenuEntry(
                                      value: data["EmpName"],
                                      label: data["EmpName"]);
                                },
                              )
                            : const [DropdownMenuEntry(value: "", label: "")]);
                  },
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: BlocBuilder<AdminLeaveBloc, AdminLeaveState>(
                  builder: (context, state) {
                    return DropdownMenu(
                        label: const Text("Leave Type"),
                        controller: leaveContr.leaveController,
                        inputDecorationTheme: InputDecorationTheme(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10))),
                        width: double.infinity,
                        dropdownMenuEntries: leaveContr.leaveTypeList.isNotEmpty
                            ? List.generate(
                                leaveContr.leaveTypeList.length,
                                (index) {
                                  final data = leaveContr.leaveTypeList[index];
                                  return DropdownMenuEntry(
                                      value: data, label: data);
                                },
                              )
                            : const [DropdownMenuEntry(value: "", label: "")]);
                  },
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                  child: AppConstants.customTextField(
                hint: "From",
                controller: leaveContr.fromDateController,
                onTap: () async {
                  final picked = await showDatePicker(
                      context: context,
                      initialEntryMode: DatePickerEntryMode.calendarOnly,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100));
                  if (picked != null) {
                    leaveContr
                        .add(AdminLeaveDateAssingEvent(num: 1, date: picked));
                  }
                },
                isReadOnly: true,
                suffix: Icon(Icons.calendar_month),
                suffixConstraints: const BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
              )),
              Expanded(
                  child: AppConstants.customTextField(
                hint: "To",
                isReadOnly: true,
                onTap: () async {
                  final picked = await showDatePicker(
                      context: context,
                      initialEntryMode: DatePickerEntryMode.calendarOnly,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100));
                  if (picked != null) {
                    leaveContr
                        .add(AdminLeaveDateAssingEvent(num: 2, date: picked));
                  }
                  if (leaveContr.leaveDurationController.text != "" &&
                      leaveContr.leaveDurationController.text != "Full Day" &&
                      leaveContr.fromDateController.text.isNotEmpty) {
                    // Copy fromDateController value to toDateController
                    leaveContr.toDateController.text =
                        leaveContr.fromDateController.text;

                    // Parse from date text to DateTime
                    final fromDateText = leaveContr.fromDateController.text;
                    DateTime? parsedFromDate;
                    try {
                      parsedFromDate =
                          DateFormat("yyyy-MM-dd").parse(fromDateText);
                    } catch (_) {
                      parsedFromDate = null;
                    }

                    if (parsedFromDate != null) {
                      leaveContr.add(
                        AdminLeaveDateAssingEvent(num: 2, date: parsedFromDate),
                      );
                    }
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg:
                            "You Can't select different To date when the Duration is not full day",
                        isSuccess: false);
                  }
                },
                controller: leaveContr.toDateController,
                    suffix: Icon(Icons.calendar_month),
                    suffixConstraints:  BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),

              )),
            ],
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: BlocBuilder<AdminLeaveBloc, AdminLeaveState>(
              builder: (context, state) {
                return DropdownMenu(
                    label: const Text("Leave Duration"),
                    controller: leaveContr.leaveDurationController,
                    onSelected: (selected) {
                      leaveContr.leaveDurationController.text = selected;

                      // If selected duration is NOT "Full Day" and from date is set
                      if (selected != null &&
                          selected != "Full Day" &&
                          leaveContr.fromDateController.text.isNotEmpty) {
                        // Copy fromDateController value to toDateController
                        leaveContr.toDateController.text =
                            leaveContr.fromDateController.text;

                        // Parse from date text to DateTime
                        final fromDateText = leaveContr.fromDateController.text;
                        DateTime? parsedFromDate;
                        try {
                          parsedFromDate =
                              DateFormat("yyyy-MM-dd").parse(fromDateText);
                        } catch (_) {
                          parsedFromDate = null;
                        }

                        if (parsedFromDate != null) {
                          leaveContr.add(
                            AdminLeaveDateAssingEvent(
                                num: 2, date: parsedFromDate),
                          );
                        }
                      }
                    },
                    inputDecorationTheme: InputDecorationTheme(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10))),
                    width: double.infinity,
                    dropdownMenuEntries:
                        leaveContr.leaveDurationTypeList.isNotEmpty
                            ? List.generate(
                                leaveContr.leaveDurationTypeList.length,
                                (index) {
                                  final data =
                                      leaveContr.leaveDurationTypeList[index];
                                  return DropdownMenuEntry(
                                      value: data, label: data);
                                },
                              )
                            : const [DropdownMenuEntry(value: "", label: "")]);
              },
            ),
          ),
          SizedBox(
            height: 15.h,
          ),
          AppConstants.customTextField(
            hint: "Reason",
            maxLines: 1,
            controller: leaveContr.reasonController,
          ),
          Padding(
            padding: EdgeInsets.all(10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                    onPressed: () {
                      leaveContr.add(AdminLeaveClearVariableEvent());
                    },
                    style: ButtonStyle(
                        backgroundColor:
                            const WidgetStatePropertyAll(Colors.white),
                        fixedSize: WidgetStatePropertyAll(
                          Size(120.w, 40.h),
                        ),
                        shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                            side: const BorderSide(),
                            borderRadius: BorderRadius.circular(10)))),
                    child: Text(
                      'Reset',
                      style: GoogleFonts.roboto(
                          color: Colors.black,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500),
                    )),
                SizedBox(
                  width: 10.h,
                ),
                ElevatedButton(
                    onPressed: () {
                      leaveContr.add(AdminLeaveApplyLeaveEvent());
                    },
                    style: ButtonStyle(
                        fixedSize: WidgetStatePropertyAll(
                          Size(120.w, 40.h),
                        ),
                        backgroundColor: const WidgetStatePropertyAll(
                          appColors.primaryColor,
                        ),
                        shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)))),
                    child: BlocBuilder<AdminLeaveBloc, AdminLeaveState>(
                      builder: (context, state) {
                        if (state is AdminLeaveApplyingState) {
                          return const CircularProgressIndicator(
                            color: Colors.white,
                          );
                        }
                        return Text(
                          'Save',
                          style: GoogleFonts.roboto(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500),
                        );
                      },
                    )),
              ],
            ),
          ),
          const AdminLeaveViewAll()
        ],
      ),
    );
  }
}
