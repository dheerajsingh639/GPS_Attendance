import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/machine_master/machine_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/machine_master/widgets/machin_master_add_screen_button.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/machine_master/widgets/machine_master_add_screen_first_part.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/machine_master/widgets/machine_master_add_screen_second_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MachineMasterAddScreen extends StatelessWidget {
  const MachineMasterAddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final machineContr = BlocProvider.of<MachineMasterBloc>(context);
    machineContr.add(MachineMasterGetAllBranchEvent());

    return BlocBuilder<MachineMasterBloc, MachineMasterState>(
      builder: (context, state) {
        return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppConstants.customAppBar(
                ctx: context,
                title: "${machineContr.isEdit ? "Edit" : "Add"} Screen"),
            body: ListView(
              children: const [
                MachineMasterAddScreenFirstPart(),
                MachineMasterAddScreenSecondPart(),
                MachinMasterAddScreenButton()
              ],
            ));
      },
    );
  }
}
