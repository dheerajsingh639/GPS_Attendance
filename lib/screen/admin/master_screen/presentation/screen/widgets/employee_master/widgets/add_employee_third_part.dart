import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:flutter/material.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddEmployeeThirdPart extends StatelessWidget {
  const AddEmployeeThirdPart({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeContr = BlocProvider.of<EmployeeMasterBloc>(context);

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            children: [
              BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                builder: (context, state) {
                  return DropdownMenu<String>(
                      label: const Text("Policy",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                      controller: employeeContr.policyController,
                      inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10))),
                      width: double.infinity,
                      onSelected: (value) {
                        employeeContr.add(EmployeeMasterIdAssignEvent(
                            num: 6, id: value.toString()));
                      },
                      dropdownMenuEntries: employeeContr.policyList.isNotEmpty
                          ? List.generate(
                              employeeContr.policyList.length,
                              (index) => DropdownMenuEntry(
                                  value: employeeContr.policyList[index]
                                          ["OTimePoliceId"]
                                      .toString(),
                                  label: employeeContr.policyList[index]
                                      ["OfficeTimePolicyName"]),
                            )
                          : const [
                              DropdownMenuEntry(value: "", label: ""),
                            ]);
                },
              ),
              SizedBox(
                height: 20.h,
              ),
              
            ],
          ),
        ),

        AppConstants.customTextField(
            hint: "Phone Number",
            maxLength: 10,
            isNumberOnly: true,
            controller: employeeContr.phoneController),
        SizedBox(
          height: 20.h,
        ),
      ],
    );
  }
}
