import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/screens/leave_master_add_screen.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/widgets/leave_master_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeaveMasterScreen extends StatelessWidget {
  const LeaveMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<LeaveMasterBloc>(context);
    leaveContr.add(LeaveMasterGetAllLeaveEvent());
    return Scaffold(
        backgroundColor: Colors.white,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            leaveContr.add(LeaveMasterClearVariableEvent());
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => const LeaveMasterAddScreen(),
            ));
          },
          backgroundColor: appColors.primaryColor,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
        appBar: AppConstants.customAppBar(ctx: context, title: 'Leave Master'),
        body: ListView(
          children: [
            SizedBox(
              height: 20.h,
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LeaveMasterListView(),
                ],
              ),
            ),
          ],
        ));
  }
}
