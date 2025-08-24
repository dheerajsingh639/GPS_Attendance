import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/widgets/leave_master_add_define_leave.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/widgets/leave_master_add_summary.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/widgets/leave_master_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LeaveMasterAddScreen extends StatelessWidget {
  const LeaveMasterAddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<LeaveMasterBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "${leaveContr.isEdit ? "Edit" : "Add"} Screen"),
      body: ListView(
        children: const [
          LeaveMasterAddDefineLeave(),
          LeaveMasterAddSummary(),
          LeaveMasterButton()
        ],
      ),
    );
  }
}
