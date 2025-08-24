import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/office_time_policy/widgets/add_office_policy_employee_details.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/office_time_policy/widgets/add_office_policy_field.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/office_time_policy/widgets/add_office_time_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddOfficePolicy extends StatelessWidget {
  const AddOfficePolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context,
          title:
              "${context.read<OfficeTimePolicyBloc>().isEdit ? "Edit" : "Add"} Policy"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            const AddOfficePolicyEmployeeDetails(),
            const AddOfficePolicyField(),
            const AddOfficeTimeButton(),
          ],
        ),
      ),
    );
  }
}
