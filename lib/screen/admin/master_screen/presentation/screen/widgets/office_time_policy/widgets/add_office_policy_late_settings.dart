import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddOfficePolicyLateSettings extends StatelessWidget {
  const AddOfficePolicyLateSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final officeContr = BlocProvider.of<OfficeTimePolicyBloc>(context);

    return BlocBuilder<OfficeTimePolicyBloc, OfficeTimePolicyState>(
      builder: (context, state) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                    value: officeContr.lateSettingEnable,
                    onChanged: (value) {
                      officeContr
                          .add(OfficeTimePolicyCheckBoxChangedEvent(number: 1));
                    }),
                const Text(
                  "Late Setting Enable",
                )
              ],
            ),
            Wrap(
              children: [
                Row(
                  children: [
                    Radio(
                        value: true,
                        groupValue: officeContr.isFromAttendance,
                        onChanged: (value) {
                          officeContr.add(
                              OfficeTimePolicyRadioButtonChangedEvent(
                                  number: 1));
                        }),
                    const Text("Deduct From Attendance")
                  ],
                ),
                Row(
                  children: [
                    Radio(
                        value: false,
                        groupValue: officeContr.isFromAttendance,
                        onChanged: (value) {
                          officeContr.add(
                              OfficeTimePolicyRadioButtonChangedEvent(
                                  number: 2));
                        }),
                    const Text("Detect Leave Balance")
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.h),
              child: DropdownMenu<String>(
                  width: double.infinity,
                  menuHeight: 250.h,
                  initialSelection: officeContr.markifLateController.text,
                  controller: officeContr.markifLateController,
                  label: const Text("Cut Days"),
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  dropdownMenuEntries: officeContr.isFromAttendance
                      ? List.generate(
                          officeContr.cutDays.length,
                          (index) {
                            return DropdownMenuEntry(
                                value: officeContr.cutDays[index],
                                label: officeContr.cutDays[index]);
                          },
                        )
                      : [
                          DropdownMenuEntry(
                              value: officeContr.deductLeave,
                              label: officeContr.deductLeave)
                        ]),
            ),
          ],
        );
      },
    );
  }
}
