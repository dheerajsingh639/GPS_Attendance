import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/machine_master/machine_master_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';

class MachineMasterAddScreenFirstPart extends StatelessWidget {
  const MachineMasterAddScreenFirstPart({super.key});

  @override
  Widget build(BuildContext context) {
    final machineContr = BlocProvider.of<MachineMasterBloc>(context);

    return Column(
      children: [
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            label: "Machine No",
            hint: "please enter a unique Machine No.",
            controller: machineContr.deviceNoController,
            isNumberOnly: true),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            label: "Device Serial No",
            isReadOnly: machineContr.isEdit,
            hint: "please enter a unique serial No.",
            controller: machineContr.deviceSerialController),
        SizedBox(
          height: 20.h,
        ),
        AppConstants.customTextField(
            hint: "Device Name", controller: machineContr.deviceNameController),
        SizedBox(
          height: 20.h,
        ),
        // AppConstants.customTextField(
        //     hint: "Device Model",
        //     controller: machineContr.deviceModelController),
        // SizedBox(
        //   height: 20.h,
        // ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: DropdownMenu(
              width: double.infinity,
              label: Text(machineContr.modeTitle),
              controller: machineContr.modeController,
              initialSelection: machineContr.modeController.text,
              dropdownMenuEntries: machineContr.mode.isNotEmpty
                  ? List.generate(
                      machineContr.mode.length,
                      (index) {
                        final data = machineContr.mode[index];
                        return DropdownMenuEntry(value: data, label: data);
                      },
                    )
                  : [const DropdownMenuEntry(value: "", label: "")]),
        ),
        SizedBox(
          height: 20.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocConsumer<MachineMasterBloc, MachineMasterState>(
            listener: (context, state) {
              if (state is MachineMasterGotAllDeviceModelErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            },
            builder: (context, state) {
              if (state is MachineMasterGettingAllDeviceModelState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return DropdownMenu(
                  width: double.infinity,
                  label: Text(machineContr.deviceModelTitle),
                  initialSelection: machineContr.deviceModelController.text,
                  onSelected: (value) =>
                      machineContr.add(MachineMasterGetDevicePortEvent()),
                  controller: machineContr.deviceModelController,
                  dropdownMenuEntries: machineContr.deviceModelList.isNotEmpty
                      ? List.generate(
                          machineContr.deviceModelList.length,
                          (index) {
                            final data = machineContr.deviceModelList[index];
                            return DropdownMenuEntry(value: data, label: data);
                          },
                        )
                      : [const DropdownMenuEntry(value: "", label: "")]);
            },
          ),
        ),
        SizedBox(
          height: 20.h,
        ),
      ],
    );
  }
}
