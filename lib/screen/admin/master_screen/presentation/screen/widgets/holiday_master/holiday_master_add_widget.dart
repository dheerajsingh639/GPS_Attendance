import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/holiday_master/holiday_master_bloc.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HolidayMasterAddWidget extends StatelessWidget {
  const HolidayMasterAddWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final holidayContr = BlocProvider.of<HolidayMasterBloc>(context);

    return Column(
      children: [
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocBuilder<HolidayMasterBloc, HolidayMasterState>(
            builder: (context, state) {
              // log("hello ${holidayContr.selectedEmployeeList.toString()} -state ${state}");
              return DropdownSearch.multiSelection(
                // selectedItems: holidayContr.selectedEmployeeList,
                decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                        label: const Text("Select Employees"),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)))),
                key: holidayContr.key,
                onChanged: (value) {
                  ////print("edit n shesham $value");
                  holidayContr.add(HolidayMasterEmployeesSelectedEvent(
                    data: value,
                  ));
                },
                compareFn: (item1, item2) => item1 == item2,
                items: (filter, loadProps) {
                  return List.generate(
                    holidayContr.employeeList!.length,
                    (index) {
                      return '${holidayContr.employeeList![index]["empname"]}';
                    },
                  );
                },
                popupProps: PopupPropsMultiSelection.menu(
                  showSearchBox: true,
                  checkBoxBuilder:
                      (context, String item, isDisabled, isSelected) {
                    return Checkbox(value: isSelected, onChanged: (value) {});
                  },
                  fit: FlexFit.loose,
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          controller: holidayContr.holidayNameController,
          hint: 'Holiday Name',
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          hint: "Select Date",
          controller: holidayContr.dateSelectedController,
          isReadOnly: true,
          suffix: Icon(Icons.calendar_month),
          suffixConstraints:  BoxConstraints(
            minWidth: 32,
            minHeight: 32,
          ),
          onTap: () async {
            final DateTime? picked = await showDialog(
              context: context,
              builder: (context) {
                return DatePickerDialog(
                    firstDate: DateTime(2000),
                    initialDate: DateTime.now(),
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                    lastDate: DateTime(2100));
              },
            );
            if (picked != null) {
              holidayContr.add(HolidayMasterDateSelectedEvent(date: picked));
            }
          },
        ),
        SizedBox(height: 20.h),
        AppConstants.customTextField(
          controller: holidayContr.descriptionController,
          hint: "Description",
        ),
        SizedBox(height: 30.h),
      ],
    );
  }
}
