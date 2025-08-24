import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_event.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart'; // For formatting date

class ApplyLeaveScreen extends StatefulWidget {
  const ApplyLeaveScreen({super.key});

  @override
  _ApplyLeaveScreenState createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  @override
  Widget build(BuildContext context) {
    final homeController = BlocProvider.of<HomeScreenBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Apply For Leave"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: AppConstants.customTextField(
                        isPadded: true,
                        isReadOnly: true,
                        controller: homeController.fromDateController,
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (pickedDate != null) {
                            homeController.selectedFromLeaveDate = pickedDate;
                            homeController.fromDateController.text =
                                DateFormat('yyyy-MM-dd').format(
                                    homeController.selectedFromLeaveDate!);
                          }
                        },
                        hint: "From Date"
                        // decoration: InputDecoration(
                        //   labelText: 'From Date',
                        //   labelStyle: TextStyle(fontSize: 16.sp),
                        //   border: OutlineInputBorder(
                        //     borderRadius: BorderRadius.circular(8.r),
                        //   ),
                        //   hintText: homeController.selectedFromLeaveDate != null
                        //       ? DateFormat('yyyy-MM-dd')
                        //           .format(homeController.selectedFromLeaveDate!)
                        //       : 'Select Date',
                        // ),
                        ),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Expanded(
                    child: AppConstants.customTextField(
                      isPadded: true,
                      isReadOnly: true,
                      controller: homeController.toDateController,
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate:
                          homeController.selectedFromLeaveDate ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate != null) {
                          setState(() {
                            homeController.selectedToLeaveDate = pickedDate;
                            homeController.toDateController.text =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                          });
                        }
                      },
                      hint: 'To Date',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              BlocConsumer<HomeScreenBloc, HomeScreenState>(
                listener: (context, state) {
                  if (state is LeaveAppliedForEmployeeState) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "leave Applied successfully",
                        isSuccess: true);
                     homeController.selectedLeaveDurationType = null;
                     homeController.leaveDurationController.text = "";
                    Navigator.of(context).pop();
                  } else if (state is LeaveAppliedForEmployeeErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  }
                },
                builder: (context, state) {
                  return DropdownButtonFormField<String>(
                    value: homeController.selectedLeaveType,
                    onChanged: (newValue) {
                      homeController.selectedLeaveType = newValue;
                    },
                    decoration: InputDecoration(
                      labelText: 'Choose Leave Type',
                      labelStyle: TextStyle(fontSize: 16.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    items: homeController.leaveTypes.isNotEmpty
                        ? homeController.leaveTypes
                            .map((type) => DropdownMenuItem(
                                  value: type,
                                  child: Text(type,
                                      style: TextStyle(fontSize: 16.sp)),
                                ))
                            .toList()
                        : [const DropdownMenuItem(child: Text("No Data"))],
                  );
                },
              ),
              SizedBox(height: 20.h),
 BlocBuilder<HomeScreenBloc, HomeScreenState>(
                  builder: (context, state) {
                    return DropdownMenu(
                        label: const Text("Leave Duration"),
                        onSelected: (newValue) {
                      homeController.selectedLeaveDurationType = newValue;

  // If not Full Day, set To Date same as From Date and disable it
  if (newValue != "Full Day" &&
      homeController.selectedFromLeaveDate != null) {
    homeController.selectedToLeaveDate = homeController.selectedFromLeaveDate;
    homeController.toDateController.text =
        DateFormat('yyyy-MM-dd').format(homeController.selectedFromLeaveDate!);
  } 
  // Trigger UI update if you're in a StatefulWidget
  // setState(() {});
                    },
                        controller: homeController.leaveDurationController,
                        inputDecorationTheme: InputDecorationTheme(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10))),
                        width: double.infinity,
                        dropdownMenuEntries: homeController.leaveDurationTypeList.isNotEmpty
                            ? List.generate(
                                homeController.leaveDurationTypeList.length,
                                (index) {
                                  final data = homeController.leaveDurationTypeList[index];
                                  return DropdownMenuEntry(
                                      value: data, label: data);
                                },
                              )
                            : const [DropdownMenuEntry(value: "", label: "")]);
                  },
                ),
              
              SizedBox(height: 20.h),
              TextField(
                controller: homeController.employeeReasonController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Reason',
                  labelStyle: TextStyle(fontSize: 16.sp),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              SizedBox(
                width: 345.w,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    backgroundColor: appColors.primaryColor,
                  ),
                  onPressed: () {
                   final isHalfDay = homeController.selectedLeaveDurationType != "Full Day";

  // Check all mandatory fields
                  final isValid = homeController.selectedFromLeaveDate != null &&
                      homeController.selectedLeaveDurationType != null &&
                      homeController.selectedLeaveType != null &&
                      homeController.selectedLeaveType != "No Data" &&
                      homeController.employeeReasonController.text.isNotEmpty &&
                      (
                        isHalfDay
                          ? homeController.selectedToLeaveDate == homeController.selectedFromLeaveDate
                          : homeController.selectedToLeaveDate != null
                      );

                  if (isValid) {
                    homeController.add(LeaveApplyForEmployeeEvent());
                  } else if (homeController.selectedLeaveType == "No Data") {
                    AppConstants.customSnackBar(
                      ctx: context,
                      msg:
                        "You can't apply for the leave because no leave type is available. Please contact HR.",
                      isSuccess: false,
                    );
                  } else if (isHalfDay &&
                      homeController.selectedToLeaveDate != homeController.selectedFromLeaveDate) {
                    homeController.selectedToLeaveDate = homeController.selectedFromLeaveDate;
                    
                    homeController.add(LeaveApplyForEmployeeEvent());
                  } else {
                    AppConstants.customSnackBar(
                      ctx: context,
                      msg: "Please fill in all fields.",
                      isSuccess: false,
                    );
                  }
                  },
                  child: Text(
                    'Apply Leave',
                    style: TextStyle(fontSize: 18.sp, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
