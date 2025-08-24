import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/bloc/admin_team_attendance_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/screens/widgets/admin_team_attendance_view_all.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../../../global/colors.dart';

class AdminTeamAttendance extends StatelessWidget {
  const AdminTeamAttendance({super.key, required this.isBackNeeded});

  final bool isBackNeeded;

  @override
  Widget build(BuildContext context) {
    final teamAtteContr = BlocProvider.of<AdminTeamAttendanceBloc>(context);
    teamAtteContr.add(AdminTeamAttendanceGetAllEmployeeEvent(ctx: context));
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.bottomAppBar(
        ctx: context,
        title: "Team Attendance",
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.h),
              child: SearchBar(
                hintText: "Search Employee",
                controller: teamAtteContr.searchController,
                elevation: const WidgetStatePropertyAll(3),
                backgroundColor: WidgetStatePropertyAll(Colors.white),
                leading: const Icon(Icons.search, color: Colors.grey),
                padding: const WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 16),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25), // rounded search bar
                    side: const BorderSide(color: appColors.primaryColor, width: 1),
                  ),
                ),
                onChanged: (value) {
                  teamAtteContr.add(AdminTeamAttendanceSearchEvent());
                },
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            const AdminTeamAttendanceViewAll()
          ],
        ),
      ),
    );
  }
}
