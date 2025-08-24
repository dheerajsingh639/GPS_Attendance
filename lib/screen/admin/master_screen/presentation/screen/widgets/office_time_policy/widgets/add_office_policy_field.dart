import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/office_time_policy/widgets/add_office_policy_late_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AddOfficePolicyField extends StatelessWidget {
  const AddOfficePolicyField({super.key});

  @override
  Widget build(BuildContext context) {
    final officeContr = BlocProvider.of<OfficeTimePolicyBloc>(context);
    return Column(
      children: [
        SizedBox(height: 20.h),
        Text(
          "Other Employee Policy Details",
          style:
              GoogleFonts.roboto(fontWeight: FontWeight.w500, fontSize: 15.sp),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.h),
          child: BlocBuilder<OfficeTimePolicyBloc, OfficeTimePolicyState>(
            builder: (context, state) {
              ////print(
              // 'require punch=${officeContr.requiredPunchController.text} $state');
              return DropdownMenu<String>(
                  width: double.infinity,
                  initialSelection: officeContr.requiredPunchController.text,
                  controller: officeContr.requiredPunchController,
                  label: const Text("Required Punches In Day"),
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  dropdownMenuEntries: List.generate(
                    officeContr.requiredPunchList.length,
                    (index) {
                      return DropdownMenuEntry(
                          value: officeContr.requiredPunchList.keys
                              .elementAt(index),
                          label: officeContr.requiredPunchList.keys
                              .elementAt(index));
                    },
                  ));
            },
          ),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.h),
          child: BlocBuilder<OfficeTimePolicyBloc, OfficeTimePolicyState>(
            builder: (context, state) {
              return DropdownMenu<String>(
                  width: double.infinity,
                  initialSelection: officeContr.singlePunchValueController.text,
                  controller: officeContr.singlePunchValueController,
                  label: const Text("Single Punch Value"),
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  dropdownMenuEntries: List.generate(
                    officeContr.singlePunchList.length,
                    (index) {
                      return DropdownMenuEntry(
                          value:
                              officeContr.singlePunchList.keys.elementAt(index),
                          label: officeContr.singlePunchList.keys
                              .elementAt(index));
                    },
                  ));
            },
          ),
        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.h),
          child: BlocBuilder<OfficeTimePolicyBloc, OfficeTimePolicyState>(
            builder: (context, state) {
              ////print("late =${officeContr.noOfLateInAMonthController.text}");
              return DropdownMenu<String>(
                  width: double.infinity,
                  menuHeight: 250.h,
                  initialSelection: officeContr.noOfLateInAMonthController.text,
                  controller: officeContr.noOfLateInAMonthController,
                  label: const Text("No Of Late In A Month"),
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  dropdownMenuEntries: List.generate(
                    31,
                    (index) {
                      return DropdownMenuEntry(
                          value: (index + 1).toString(),
                          label: (index + 1).toString());
                    },
                  ));
            },
          ),
        ),
        SizedBox(height: 20.h),
        const AddOfficePolicyLateSettings(),
        SizedBox(height: 20.h),
        BlocBuilder<OfficeTimePolicyBloc, OfficeTimePolicyState>(
          builder: (context, state) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                        value: officeContr.enableShowLunchAsOt,
                        onChanged: (value) {
                          officeContr.add(
                              OfficeTimePolicyCheckBoxChangedEvent(number: 2));
                        }),
                    const Text("Allow & Ignore Overtime")
                  ],
                )
              ],
            );
          },
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          label: "Ignore OT Setting",
          controller: officeContr.ignoreOTSettingController,
          hint: "HH:MM",
          isReadOnly: true,
          onTap: () async {
            final TimeOfDay? picked = await showDialog(
              context: context,
              builder: (context) => TimePickerDialog(
                initialTime: officeContr.ignoreOTSettingController.text.isEmpty ||
                        officeContr.ignoreOTSettingController.text == "null"
                    ? const TimeOfDay(hour: 0, minute: 0)
                    : TimeOfDay(
                        hour: int.parse(officeContr.ignoreOTSettingController.text
                                    .split(":")[0]) ==
                                0
                            ? 12
                            : int.parse(officeContr.ignoreOTSettingController.text
                                .split(":")[0]),
                        minute: int.parse(officeContr
                            .ignoreOTSettingController.text
                            .split(":")[1])),
                initialEntryMode: TimePickerEntryMode.inputOnly,
              ),
            );
            if (picked != null) {
              officeContr.add(OfficeTimePolicyTimeSelectedEvent(
                  num: 5, hour: picked.hour, minute: picked.minute));
            }
          },
        ),
      ],
    );
  }
}
