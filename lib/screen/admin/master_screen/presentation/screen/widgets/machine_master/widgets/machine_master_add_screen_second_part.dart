import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/machine_master/machine_master_bloc.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MachineMasterAddScreenSecondPart extends StatelessWidget {
  const MachineMasterAddScreenSecondPart({super.key});

  @override
  Widget build(BuildContext context) {
    final machineContr = BlocProvider.of<MachineMasterBloc>(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocConsumer<MachineMasterBloc, MachineMasterState>(
            listener: (context, state) {
              if (state is MachineMasterFieldErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              } else if (state is MachineMasterSaveErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              } else if (state is MachineMasterSaveSuccessState) {
                Navigator.of(context).pop();
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: true);
              }
            },
            builder: (context, state) {
              if (state is MachineMasterGettingAllBranchState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              return DropdownMenu(
                  width: double.infinity,
                  // initialSelection: machineContr.branchController.text,
                  label: Text(machineContr.branchTitle),
                  onSelected: (value) => machineContr
                      .add(MachineMasterBranchSelectedEvent(id: value)),
                  controller: machineContr.branchController,
                  dropdownMenuEntries: machineContr.branchList.isNotEmpty
                      ? List.generate(
                          machineContr.branchList.length,
                          (index) {
                            final data = machineContr.branchList[index];
                            return DropdownMenuEntry(
                                value: data["BranchId"],
                                label: data["Branch_Name"]);
                          },
                        )
                      : [const DropdownMenuEntry(value: "", label: "")]);
            },
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
        BlocBuilder<MachineMasterBloc, MachineMasterState>(
          builder: (context, state) {
            ////print(
            // "assign aayo =${machineContr.key.currentState?.getSelectedItems}");
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: DropdownSearch.multiSelection(
                key: machineContr.key,
                selectedItems: machineContr.selectedSrynchronisationList,
                decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                        label: const Text("Synchronisation EnrollMent"),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)))),
                onChanged: (value) {
                  ////print(value.join(","));
                  machineContr.add(MachineMasterDropDownChangedEvent());
                },
                compareFn: (item1, item2) => item1 == item2,
                items: (filter, loadProps) {
                  return List.generate(
                    machineContr.deviceList.length,
                    (index) {
                      return '${machineContr.deviceList[index]["Device_Name"]}';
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
              ),
            );
          },
        ),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Device Port",
            controller: machineContr.devicePortController,
            isReadOnly: true),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Device IP",
            controller: machineContr.deviceIPController,
            isReadOnly: true),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: DropdownMenu(
              width: double.infinity,
              label: const Text("Time Zone"),
              initialSelection: machineContr.timeZoneController.text,
              controller: machineContr.timeZoneController,
              dropdownMenuEntries: List.generate(
                machineContr.timeZoneList.length,
                (index) {
                  final data = machineContr.timeZoneList[index];
                  return DropdownMenuEntry(value: data, label: data);
                },
              )),
        ),
        SizedBox(
          height: 10.h,
        ),
      ],
    );
  }
}
