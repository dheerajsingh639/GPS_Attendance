import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AddOfficePolicyEmployeeDetails extends StatelessWidget {
  const AddOfficePolicyEmployeeDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final officeContr = BlocProvider.of<OfficeTimePolicyBloc>(context);
    return Column(
      children: [
        Text(
          "Employee's Policy Details",
          style:
              GoogleFonts.roboto(fontWeight: FontWeight.w500, fontSize: 15.sp),
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
            hint: "Policy Name", controller: officeContr.policyNameController),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          label: "Late Hour",
          hint: "HH:MM",
          controller: officeContr.lateHourController,
          isReadOnly: true,
          onTap: () async {
            final String text = officeContr.lateHourController.text;

            final TimeOfDay? picked = await showDialog(
              context: context,
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(alwaysUse24HourFormat: true),
                child: TimePickerDialog(
                  initialTime: text.isEmpty || text == "null"
                      ? const TimeOfDay(hour: 0, minute: 0)
                      : TimeOfDay(
                          hour: int.parse(text.split(":")[0]),
                          minute: int.parse(text.split(":")[1]),
                        ),
                  initialEntryMode: TimePickerEntryMode.inputOnly,
                ),
              ),
            );

            if (picked != null) {
              officeContr.add(
                OfficeTimePolicyTimeSelectedEvent(
                  num: 1,
                  hour: picked.hour,
                  minute: picked.minute,
                ),
              );
            }
          },
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          label: "Early Hour",
          controller: officeContr.earlyHourController,
          hint: "HH:MM",
          isReadOnly: true,
          onTap: () async {
            final String text = officeContr.earlyHourController.text;

            final TimeOfDay? picked = await showDialog(
              context: context,
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(alwaysUse24HourFormat: true),
                child: TimePickerDialog(
                  initialTime: text.isEmpty || text == "null"
                      ? const TimeOfDay(hour: 0, minute: 0)
                      : TimeOfDay(
                          hour: int.parse(text.split(":")[0]),
                          minute: int.parse(text.split(":")[1]),
                        ),
                  initialEntryMode: TimePickerEntryMode.inputOnly,
                ),
              ),
            );

            if (picked != null) {
              officeContr.add(
                OfficeTimePolicyTimeSelectedEvent(
                  num: 2,
                  hour: picked.hour,
                  minute: picked.minute,
                ),
              );
            }
          },
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          label: "Present Duration",
          controller: officeContr.presentDurationController,
          hint: "HH:MM",
          isReadOnly: true,
          onTap: () async {
            final String text = officeContr.presentDurationController.text;

            final TimeOfDay? picked = await showDialog(
              context: context,
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(alwaysUse24HourFormat: true),
                child: TimePickerDialog(
                  initialTime: text.isEmpty || text == "null"
                      ? const TimeOfDay(hour: 0, minute: 0)
                      : TimeOfDay(
                          hour: int.parse(text.split(":")[0]),
                          minute: int.parse(text.split(":")[1]),
                        ),
                  initialEntryMode: TimePickerEntryMode.inputOnly,
                ),
              ),
            );

            if (picked != null) {
              officeContr.add(
                OfficeTimePolicyTimeSelectedEvent(
                  num: 3,
                  hour: picked.hour,
                  minute: picked.minute,
                ),
              );
            }
          },
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          label: "Half Day Work Hour",
          controller: officeContr.halfDaysHoursController,
          hint: "HH:MM",
          isReadOnly: true,
          onTap: () async {
            final String text = officeContr.halfDaysHoursController.text;

            final TimeOfDay? picked = await showDialog(
              context: context,
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(alwaysUse24HourFormat: true),
                child: TimePickerDialog(
                  initialTime: text.isEmpty || text == "null"
                      ? const TimeOfDay(hour: 0, minute: 0)
                      : TimeOfDay(
                          hour: int.parse(text.split(":")[0]),
                          minute: int.parse(text.split(":")[1]),
                        ),
                  initialEntryMode: TimePickerEntryMode.inputOnly,
                ),
              ),
            );

            if (picked != null) {
              officeContr.add(
                OfficeTimePolicyTimeSelectedEvent(
                  num: 4,
                  hour: picked.hour,
                  minute: picked.minute,
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
