import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_state.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/shift_master/absent_shift_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/shift_master/remove_duplicate_punch_shift_master.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AddShiftMaster extends StatelessWidget {
  const AddShiftMaster({super.key});

  @override
  Widget build(BuildContext context) {
    final shiftContr = BlocProvider.of<ShiftMasterBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context,
          title: context.watch<ShiftMasterBloc>().isEdit
              ? "Edit Shift"
              : "Add Shift"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Shift Details",
                  style: GoogleFonts.roboto(
                      fontWeight: FontWeight.w500, fontSize: 15.sp),
                )
              ],
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
                hint: "Shift Name", controller: shiftContr.shiftNameController),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
                maxLength: 3,
                hint: "Shift Code",
                controller: shiftContr.shiftCodeController),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
              hint: "MM:SS",
              label: "Shift Start",
              isNumberOnly: true,
              controller: shiftContr.shiftStartController,
              maxLength: 5,
              onChanged: (value) {
                shiftContr.add(ShiftMasterClearDurationEvent());
                if (value.trim().length == 3 && !value.endsWith(':')) {
                  shiftContr.shiftStartController.text =
                      "${value.toString().substring(0, 2)}:${value.toString().substring(2)}";
                } else if (value.length > 2) {
                  if (value.endsWith(':')) {
                    shiftContr.shiftStartController.text =
                        value.substring(0, value.length - 1);

                    return;
                  } else if (int.parse(value[3]) > 5) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "enter a valid second",
                        isSuccess: false);
                  }
                }
              },
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
              hint: "MM:SS",
              label: "Shift End",
              isNumberOnly: true,
              controller: shiftContr.shiftEndController,
              maxLength: 5,
              onChanged: (value) {
                if (value.trim().length == 3 && !value.endsWith(':')) {
                  shiftContr.shiftEndController.text =
                      "${value.toString().substring(0, 2)}:${value.toString().substring(2)}";
                } else if (value.length > 2) {
                  if (value.endsWith(':')) {
                    shiftContr.shiftEndController.text =
                        value.substring(0, value.length - 1);
                    shiftContr.add(ShiftMasterClearDurationEvent());
                    return;
                  } else if (int.parse(value[3]) > 5) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "enter a valid second",
                        isSuccess: false);
                  } else if (value.trim().length == 5) {
                    shiftContr.add(ShiftMasterCheckDurationEvent());
                    return;
                  }
                }
                shiftContr.add(ShiftMasterClearDurationEvent());
              },
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
                hint: "Duration",
                isReadOnly: true,
                controller: shiftContr.durationController),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: DropdownMenu<String>(
                // key: shiftContr.keyNightShift,
                label: const Text("Is Night Shift"),
                width: double.infinity,
                controller: shiftContr.isNightShiftController,
                dropdownMenuEntries: List.generate(
                  shiftContr.nightShift.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.nightShift[index]),
                        label: (shiftContr.nightShift[index]));
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      "Second Weekly Off Days Condition",
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w500,
                        fontSize: 40.sp, // chahe bada karlo
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: BlocBuilder<ShiftMasterBloc, ShiftMasterState>(
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: shiftContr.isOne,
                            onChanged: (value) {
                              shiftContr.add(
                                  ShiftMasterChechBoxChangedEvent(toChange: 1));
                            },
                          ),
                          const Text("I"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: shiftContr.isTwo,
                            onChanged: (value) {
                              shiftContr.add(
                                  ShiftMasterChechBoxChangedEvent(toChange: 2));
                            },
                          ),
                          const Text("II"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: shiftContr.isThree,
                            onChanged: (value) {
                              shiftContr.add(
                                  ShiftMasterChechBoxChangedEvent(toChange: 3));
                            },
                          ),
                          const Text("III"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: shiftContr.isFour,
                            onChanged: (value) {
                              shiftContr.add(
                                  ShiftMasterChechBoxChangedEvent(toChange: 4));
                            },
                          ),
                          const Text("IV"),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: shiftContr.isFive,
                            onChanged: (value) {
                              shiftContr.add(
                                  ShiftMasterChechBoxChangedEvent(toChange: 5));
                            },
                          ),
                          const Text("V"),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.h),
              child: DropdownMenu<String>(
                label: const Text("First Weekly Off"),
                width: double.infinity,
                controller: shiftContr.firstWeeklyOffController,
                dropdownMenuEntries: List.generate(
                  shiftContr.days.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.days[index]),
                        label: (shiftContr.days[index]));
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: DropdownMenu<String>(
                controller: shiftContr.secondWeeklyOffController,
                label: const Text("Second Weekly Off"),
                width: double.infinity,
                dropdownMenuEntries: List.generate(
                  shiftContr.days.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.days[index]),
                        label: (shiftContr.days[index]));
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: DropdownMenu<String>(
                controller: shiftContr.secondWOTypeController,
                label: const Text("Second WO Type"),
                width: double.infinity,
                dropdownMenuEntries: List.generate(
                  shiftContr.shiftType.length,
                  (index) {
                    return DropdownMenuEntry(
                        value: (shiftContr.shiftType[index]),
                        label: (shiftContr.shiftType[index]));
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: DropdownMenu<String>(
                controller: shiftContr.halfDayShiftController,
                label: const Text("Half Day Shift"),
                width: double.infinity,
                dropdownMenuEntries: List.generate(
                  shiftContr.halfDayShiftList.length,
                  (index) {
                    return DropdownMenuEntry(
                        value:
                            (shiftContr.halfDayShiftList.keys.elementAt(index)),
                        label: (shiftContr.halfDayShiftList.keys
                            .elementAt(index)
                            .toString()));
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
              hint: "MM:SS",
              label: " Remove Dupliacte punch",
              isNumberOnly: true,
              controller: shiftContr.removePunchController,
              maxLength: 5,
              onChanged: (value) {
                if (value.trim().length == 3 && !value.endsWith(':')) {
                  shiftContr.removePunchController.text =
                      "${value.toString().substring(0, 2)}:${value.toString().substring(2)}";
                  ////print("entered 1");
                } else if (value.length > 2) {
                  if (value.endsWith(':')) {
                    shiftContr.removePunchController.text =
                        value.substring(0, value.length - 1);
                    return;
                  } else if (int.parse(value[3]) > 5) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "enter a valid second",
                        isSuccess: false);
                  }
                }
              },
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
              hint: "MM:SS",
              label: "Max Early hour allow",
              controller: shiftContr.earlyHourController,
              isNumberOnly: true,
              maxLength: 5,
              onChanged: (value) {
                if (value.trim().length == 3 && !value.endsWith(':')) {
                  shiftContr.earlyHourController.text =
                      "${value.toString().substring(0, 2)}:${value.toString().substring(2)}";
                  ////print("entered 2");
                } else if (value.length > 2) {
                  if (value.endsWith(':')) {
                    shiftContr.earlyHourController.text =
                        value.substring(0, value.length - 1);
                    return;
                  } else if (int.parse(value[3]) > 5) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "enter a valid second",
                        isSuccess: false);
                  }
                }
              },
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
              hint: "MM:SS",
              label: " Max OT Allow",
              isNumberOnly: true,
              controller: shiftContr.otAllowController,
              maxLength: 5,
              onChanged: (value) {
                if (value.trim().length == 3 && !value.endsWith(':')) {
                  shiftContr.otAllowController.text =
                      "${value.toString().substring(0, 2)}:${value.toString().substring(2)}";
                  ////print("entered 3");
                } else if (value.length > 2) {
                  if (value.endsWith(':')) {
                    shiftContr.otAllowController.text =
                        value.substring(0, value.length - 1);
                    return;
                  } else if (int.parse(value[3]) > 5) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "enter a valid second",
                        isSuccess: false);
                  }
                }
              },
            ),
            SizedBox(height: 20.h),
            AppConstants.customTextField(
                hint: "No .of Present for Weekly Off",
                maxLength: 1,
                isNumberOnly: true,
                controller: shiftContr.presentController),
            SizedBox(height: 20.h),
            const AbsentShiftMaster(),
            SizedBox(height: 20.h),
            const RemoveDuplicatePunchShiftMaster(),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      shiftContr.add(ShiftMasterClearVaribleEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Colors.grey),
                      fixedSize: Size(120.w, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      'Reset',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  ElevatedButton(
                    onPressed: () {
                      shiftContr.add(ShiftMasterSaveClickedEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryColor,
                      fixedSize: Size(120.w, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: BlocConsumer<ShiftMasterBloc, ShiftMasterState>(
                      listener: (context, state) {
                        if (state is ShiftMasterFieldErrorState) {
                          AppConstants.customSnackBar(
                              ctx: context, msg: state.msg, isSuccess: false);
                        } else if (state is ShiftMasterSaveErrorState) {
                          AppConstants.customSnackBar(
                              ctx: context, msg: state.msg, isSuccess: false);
                        } else if (state is ShiftMasterSaveSuccessState) {
                          AppConstants.customSnackBar(
                              ctx: context, msg: state.msg, isSuccess: true);
                          Navigator.of(context).pop();
                        }
                      },
                      builder: (context, state) {
                        if (state is ShiftMasterSavingState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return Text(
                          shiftContr.isEdit ? "Update" : 'Save',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
