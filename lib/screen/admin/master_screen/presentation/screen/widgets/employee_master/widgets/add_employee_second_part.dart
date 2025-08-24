import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddEmployeeSecondPart extends StatelessWidget {
  const AddEmployeeSecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeContr = BlocProvider.of<EmployeeMasterBloc>(context);
    return Column(
      children: [
        SizedBox(
          height: 10.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
            builder: (context, state) {
              return DropdownMenu<String>(
                  label: const Text("Shift Name",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                  controller: employeeContr.shiftController,
                  onSelected: (value) {
                    employeeContr.add(EmployeeMasterIdAssignEvent(
                        num: 5, id: value.toString()));
                    employeeContr.add(EmployeeMasterGetShiftDetailsEvent(
                        id: value.toString()));
                  },
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  width: double.infinity,
                  dropdownMenuEntries: employeeContr.shiftList.isNotEmpty
                      ? List.generate(
                          employeeContr.shiftList.length,
                          (index) => DropdownMenuEntry(
                              value: employeeContr.shiftList[index]["ShiftId"]
                                  .toString(),
                              label: employeeContr.shiftList[index]
                                  ["ShiftName"]),
                        )
                      : const [
                          DropdownMenuEntry(value: "", label: ""),
                        ]);
            },
          ),
        ),
        Column(
          children: [
            SizedBox(
              height: 20.h,
            ),
            // AppConstants.customTextField(
            //     hint: "First Off Day",
            //     // isReadOnly: true,
            //     controller: employeeContr.firstOffDayController),
            BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: DropdownMenu<String>(
                      label: const Text("First Off Day",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                      controller: employeeContr.firstOffDayController,
                      onSelected: (value) {},
                      inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10))),
                      width: double.infinity,
                      dropdownMenuEntries: List.generate(
                        employeeContr.days.length,
                        (index) => DropdownMenuEntry(
                            value: employeeContr.days[index],
                            label: employeeContr.days[index]),
                      )),
                );
              },
            ),
            SizedBox(
              height: 20.h,
            ),
            // AppConstants.customTextField(
            //     hint: "Second Off Day Type",
            //     // isReadOnly: true,
            //     controller: employeeContr.secondOffdayTypeController),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                builder: (context, state) {
                  return DropdownMenu<String>(
                      label: const Text("Second Off Day Type",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                      controller: employeeContr.secondOffdayTypeController,
                      onSelected: (value) {},
                      inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10))),
                      width: double.infinity,
                      dropdownMenuEntries: List.generate(
                        employeeContr.shiftType.length,
                        (index) => DropdownMenuEntry(
                            value: employeeContr.shiftType[index],
                            label: employeeContr.shiftType[index]),
                      ));
                },
              ),
            ),
            SizedBox(
              height: 20.h,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                builder: (context, state) {
                  return DropdownMenu<String>(
                      label: const Text("Second Off Day",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                      controller: employeeContr.secondOffdayController,
                      onSelected: (value) {},
                      inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10))),
                      width: double.infinity,
                      dropdownMenuEntries: List.generate(
                        employeeContr.days.length,
                        (index) => DropdownMenuEntry(
                            value: employeeContr.days[index],
                            label: employeeContr.days[index]),
                      ));
                },
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            AppConstants.customTextField(
                hint: "Half Day Shift Id",
                isReadOnly: true,
                controller: employeeContr.halfDayShiftController),
            SizedBox(
              height: 20.h,
            ),
            BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
              builder: (context, state) {
                return Transform.translate(
                  offset: Offset(0, -10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) {
                        return Row(
                          children: [
                            Checkbox(
                                value: index + 1 ==
                                    employeeContr.secondOffDaysList[index],
                                onChanged: (v) {
                                  employeeContr.add(
                                      EmployeeMasterShiftChangeCheckBoxEvent(
                                          index: index));
                                }),
                            Text(employeeContr.secondOffDaysLetterList[index])
                          ],
                        );
                      },
                    ),
                  ),
                );
              },
            )
          ],
        )
      ],
    );
  }
}
