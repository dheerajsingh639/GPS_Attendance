import 'dart:convert';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_state.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddEmployeeFirstPart extends StatelessWidget {
  const AddEmployeeFirstPart({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeContr = BlocProvider.of<EmployeeMasterBloc>(context);

    return Column(
      children: [
        SizedBox(
          height: 20.h,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile photo section on the left
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                builder: (context, state) {
                  return GestureDetector(
                    onTap: () {
                      employeeContr
                          .add(EmployeeMasterImagePickerClickedEvent());
                    },
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        CircleAvatar(
                          radius: 50.h,
                          backgroundImage: employeeContr.imagInBase64 == ""
                              ?  AssetImage(assetsImage().userImageIcon)
                              : MemoryImage(
                                      base64Decode(employeeContr.imagInBase64))
                                  as ImageProvider,
                        ),
                        const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Checkbox section on the right
            // Expanded(
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
            //         builder: (context, state) {
            //           return Row(
            //             children: [
            //               Checkbox(
            //                 value: employeeContr.allowNotification,
            //                 onChanged: (value) {
            //                   employeeContr.add(
            //                       EmployeeMasterCheckBoxChangedEvent(num: 1));
            //                 },
            //               ),
            //               const Text("Allow Notifications",style: TextStyle(fontWeight: FontWeight.bold),),
            //             ],
            //           );
            //         },
            //       ),
            //       BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
            //         builder: (context, state) {
            //           final bloc = context.read<EmployeeMasterBloc>();
            //           return Padding(
            //             padding: EdgeInsets.symmetric(horizontal: 13.w),
            //             child: DropdownMenu<String>(
            //               label: const Text("Allowed Attendance Type",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
            //               controller: bloc.allowedAttendanceTypeController,
            //               inputDecorationTheme: InputDecorationTheme(
            //                 border: OutlineInputBorder(
            //                     borderRadius: BorderRadius.circular(10)),
            //               ),
            //               width: double.infinity,
            //               menuStyle: MenuStyle(
            //                 padding: MaterialStateProperty.all(EdgeInsets.zero), // shrink dropdown
            //                 minimumSize: MaterialStateProperty.all(Size(double.infinity, 40)), // menu height
            //               ),
            //               onSelected: (value) {
            //                 final selected =
            //                     bloc.allowedAttendanceType.firstWhere(
            //                   (element) => element.value == value,
            //                   orElse: () => AllowedAttendanceType(
            //                       value: "", displayText: ""),
            //                 );
            //                 bloc.allowedAttendanceTypeController.text =
            //                     selected.displayText;
            //
            //                 // Auto-toggle geofencing
            //                 if (value?.toLowerCase().contains("geofence") ??
            //                     false) {
            //                   if (!bloc.activateGeofencing) {
            //                     bloc.add(
            //                         EmployeeMasterCheckBoxChangedEvent(num: 2));
            //                   }
            //                 } else {
            //                   if (bloc.activateGeofencing) {
            //                     bloc.add(
            //                         EmployeeMasterCheckBoxChangedEvent(num: 2));
            //                   }
            //                 }
            //               },
            //               dropdownMenuEntries: bloc.allowedAttendanceType.isNotEmpty
            //                   ? List.generate(
            //                       bloc.allowedAttendanceType.length,
            //                       (index) => DropdownMenuEntry(
            //                         value:
            //                             bloc.allowedAttendanceType[index].value,
            //                         label: bloc.allowedAttendanceType[index]
            //                             .displayText,
            //                       ),
            //                     )
            //                   : const [DropdownMenuEntry(value: "", label: "")],
            //             ),
            //           );
            //         },
            //       ),
            //       // BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
            //       //   builder: (context, state) {
            //       //     final bloc = context.read<EmployeeMasterBloc>();
            //       //     final isChecked =
            //       //         (state is EmployeeMasterCheckBoxStateUpdated)
            //       //             ? state.activateGeofencing
            //       //             : bloc.activateGeofencing;
            //       //
            //       //     return Row(
            //       //       children: [
            //       //         Checkbox(
            //       //           value: isChecked,
            //       //           onChanged: (_) {
            //       //             bloc.add(
            //       //                 EmployeeMasterCheckBoxChangedEvent(num: 2));
            //       //           },
            //       //         ),
            //       //         const Text("Activate Geofencing",style: TextStyle(fontWeight: FontWeight.bold),),
            //       //       ],
            //       //     );
            //       //   },
            //       // ),
            //     ],
            //   ),
            // ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                    builder: (context, state) {
                      final bloc = context.read<EmployeeMasterBloc>();

                      bool allowNotification = false;
                      if (state is EmployeeMasterCheckBoxStateUpdated) {
                        allowNotification = state.allowNotification;
                      }

                      return Transform.translate(
                        offset: const Offset(0, -9),
                        child: Row(
                          children: [
                            Checkbox(
                              value: allowNotification,
                              onChanged: (value) {
                                bloc.add(EmployeeMasterCheckBoxChangedEvent(num: 1));
                              },
                            ),
                            Expanded(
                              child: Text(
                                "Allow Notifications",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                    builder: (context, state) {
                      final bloc = context.read<EmployeeMasterBloc>();
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 13.w),
                        child: DropdownMenu<String>(
                          textStyle: const TextStyle(
                            fontSize: 12,
                            height: 1.0, // ↓ Line spacing
                          ),
                          controller: bloc.allowedAttendanceTypeController,
                          inputDecorationTheme: const InputDecorationTheme(
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                            ),
                          ),
                          label: const Text(
                            "GPS Attendance ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          width: double.infinity,
                          menuStyle: const MenuStyle(
                            padding: WidgetStatePropertyAll(EdgeInsets.zero),
                            minimumSize: WidgetStatePropertyAll(Size(double.infinity, 40)),
                          ),
                          onSelected: (value) {
                            final selected = bloc.allowedAttendanceType.firstWhere(
                                  (element) => element.value == value,
                              orElse: () => AllowedAttendanceType(value: "", displayText: ""),
                            );
                            bloc.allowedAttendanceTypeController.text = selected.displayText;

                            if (value?.toLowerCase().contains("geofence") ?? false) {
                              if (!bloc.activateGeofencing) {
                                bloc.add(EmployeeMasterCheckBoxChangedEvent(num: 2));
                              }
                            } else {
                              if (bloc.activateGeofencing) {
                                bloc.add(EmployeeMasterCheckBoxChangedEvent(num: 2));
                              }
                            }
                          },
                          dropdownMenuEntries: bloc.allowedAttendanceType.map<DropdownMenuEntry<String>>((entry) {
                            return DropdownMenuEntry<String>(
                              value: entry.value,
                              label: entry.displayText,
                              style: ButtonStyle(
                                textStyle: WidgetStatePropertyAll(
                                  const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),

                  // BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                  //   builder: (context, state) {
                  //     final bloc = context.read<EmployeeMasterBloc>();
                  //     final isChecked =
                  //         (state is EmployeeMasterCheckBoxStateUpdated)
                  //             ? state.activateGeofencing
                  //             : bloc.activateGeofencing;
                  //
                  //     return Row(
                  //       children: [
                  //         Checkbox(
                  //           value: isChecked,
                  //           onChanged: (_) {
                  //             bloc.add(
                  //                 EmployeeMasterCheckBoxChangedEvent(num: 2));
                  //           },
                  //         ),
                  //         const Text("Activate Geofencing",style: TextStyle(fontWeight: FontWeight.bold),),
                  //       ],
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),

          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Employee Code", controller: employeeContr.empCodeController,),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Biometric ID(8 digits)",
            label: "Biometric ID",
            controller: employeeContr.cardNoController,
            maxLength: 8),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Employee Name",
            controller: employeeContr.userNameController),
        SizedBox(
          height: 10.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
          child: Column(
            children: [
              DropdownMenu<String>(
                  label: const Text("Company Name",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                  initialSelection: employeeContr.companyIdController.text,
                  controller: employeeContr.companyIdController,
                  onSelected: (value) {
                    employeeContr.add(EmployeeMasterIdAssignEvent(
                        num: 1, id: value.toString()));
                  },
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  width: double.infinity,
                  dropdownMenuEntries: employeeContr.companyList.isNotEmpty
                      ? List.generate(
                          employeeContr.companyList.length,
                          (index) => DropdownMenuEntry(
                              value: employeeContr.companyList[index]
                                      ["CompanyID"]
                                  .toString(),
                              label: employeeContr.companyList[index]
                                  ["CompanyName"]),
                        )
                      : const [
                          DropdownMenuEntry(value: "", label: ""),
                        ]),
              SizedBox(
                height: 20.h,
              ),
              DropdownMenu<String>(
                  label: const Text("Branch Name",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                  controller: employeeContr.branchIdController,
                  initialSelection: employeeContr.branchIdController.text,
                  enableSearch: true,
                  onSelected: (value) {
                    employeeContr.add(EmployeeMasterIdAssignEvent(
                        num: 2, id: value.toString()));
                  },
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  width: double.infinity,
                  dropdownMenuEntries: employeeContr.branchList.isNotEmpty
                      ? List.generate(
                          employeeContr.branchList.length,
                          (index) => DropdownMenuEntry(
                              value: employeeContr.branchList[index]["BranchId"]
                                  .toString(),
                              label: employeeContr.branchList[index]
                                      ["Branch_Name"]
                                  .toString()),
                        )
                      : const [
                          DropdownMenuEntry(value: "", label: ""),
                        ]),
              SizedBox(
                height: 20.h,
              ),
              BlocBuilder<EmployeeMasterBloc, EmployeeMasterState>(
                builder: (context, state) {
                  return DropdownSearch.multiSelection(
                    key: employeeContr.key,
                    decoratorProps: DropDownDecoratorProps(
                        decoration: InputDecoration(
                            label: const Text("Select Branch For Geo Fencing"),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)))),
                    onChanged: (value) {
                      employeeContr
                          .add(EmployeeMasterAssignBranchIdEvent(data: value));
                    },
                    compareFn: (item1, item2) => item1 == item2,
                    items: (filter, loadProps) {
                      return List.generate(
                        employeeContr.branchList.length,
                        (index) {
                          return '${employeeContr.branchList[index]["Branch_Name"]}';
                        },
                      );
                    },
                    popupProps: PopupPropsMultiSelection.menu(
                      showSearchBox: true,
                      checkBoxBuilder:
                          (context, String item, isDisabled, isSelected) {
                        return Checkbox(
                            value: isSelected, onChanged: (value) {});
                      },
                      fit: FlexFit.loose,
                    ),
                  );
                },
              ),
              SizedBox(
                height: 20.h,
              ),
              DropdownMenu<String>(
                  label: const Text("Dept Name",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                  controller: employeeContr.deptIdController,
                  initialSelection: employeeContr.deptIdController.text,
                  enableSearch: true,
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  width: double.infinity,
                  onSelected: (value) {
                    employeeContr.add(EmployeeMasterIdAssignEvent(
                        num: 3, id: value.toString()));
                  },
                  dropdownMenuEntries: employeeContr.deptList.isNotEmpty
                      ? List.generate(
                          employeeContr.deptList.length,
                          (index) => DropdownMenuEntry(
                              value: employeeContr.deptList[index]["DeptId"]
                                  .toString(),
                              label: employeeContr.deptList[index]
                                  ["Dept_Name"]),
                        )
                      : const [
                          DropdownMenuEntry(value: "", label: ""),
                        ]),
              SizedBox(
                height: 20.h,
              ),
              DropdownMenu<String>(
                  label: const Text("Designation Name",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),),
                  initialSelection: employeeContr.designationController.text,
                  controller: employeeContr.designationController,
                  enableSearch: true,
                  inputDecorationTheme: InputDecorationTheme(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                  width: double.infinity,
                  onSelected: (value) {
                    employeeContr.add(EmployeeMasterIdAssignEvent(
                        num: 4, id: value.toString()));
                  },
                  dropdownMenuEntries: employeeContr.designationList.isNotEmpty
                      ? List.generate(
                          employeeContr.designationList.length,
                          (index) => DropdownMenuEntry(
                              value: employeeContr.designationList[index]
                                      ["DesigId"]
                                  .toString(),
                              label: employeeContr.designationList[index]
                                  ["Desig_Name"]),
                        )
                      : const [
                          DropdownMenuEntry(value: "", label: ""),
                        ]),
            ],
          ),
        ),
      ],
    );
  }
}
