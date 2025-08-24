import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
// import 'package:biometrics/screen/authentication/other_domain/master_screen/presentation/bloc/branch%20master/branch_master_bloc.dart';
// import 'package:biometrics/screen/authentication/other_domain/master_screen/presentation/bloc/branch%20master/branch_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/holiday_master/holiday_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/branch_master_table.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/company_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/department_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/designation_master.dart';
// import 'package:biometrics/screen/authentication/other_domain/master_screen/presentation/widgets/edit_employee.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/employee_master/screens/employee_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/holidday_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/screens/leave_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/machine_master/screens/machine_master.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/office_time_policy.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/shift_master.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class GridViewScreen extends StatelessWidget {
  GridViewScreen({super.key});

  final List<Color> colors = [
    appColors.primaryColor,
    Colors.purple,
    Colors.purple.shade800,
    Colors.orange,
    appColors.primaryColor,
    Colors.purple,
    Colors.purple.shade800,
    Colors.orange,
    appColors.primaryColor,
    Colors.purple,
  ];

  final List<Map<String, dynamic>> cardItems = [
    {
      'name': 'Company Master',
      'icon': Icons.business,
      'page': BlocProvider(
        create: (context) =>
            CompanyMasterBloc()..add(GetCompanyMasterAllCompanyEvent()),
        child: const CompanyMasterScreen(),
      )
    },
    {
      'name': 'Branch Master',
      'icon': Icons.apartment,
      'page': const BranchMasterTable()
    },
    {
      'name': 'Department Master',
      'icon': Icons.group,
      'page': BlocProvider(
        create: (context) =>
            DepartmentMasterBloc()..add(GetAllDepartmentMasterEvent()),
        child: const DepartmentMasterScreen(),
      )
    },
    {
      'name': 'Designation Master',
      'icon': Icons.badge,
      'page': BlocProvider(
        create: (context) =>
            DesignationMasterBloc()..add(DesignationMasterGetAllEvent()),
        child: const DesignationMasterScreen(),
      )
    },
    {
      'name': 'Office Time Policy',
      'icon': Icons.schedule,
      'page': const OfficeTimePolicy()
    },
    {
      'name': 'Shift Master',
      'icon': Icons.access_time,
      'page': const ShiftMasterScreen()
    },
    {
      'name': 'Employee Master',
      'icon': Icons.person,
      'page': const EmployeeMaster(
        isFromHome: false,
      )
    },
    {
      'name': 'Holiday Master',
      'icon': Icons.celebration,
      'page': BlocProvider(
        create: (context) =>
            HolidayMasterBloc()..add(HolidayMasterGetAllHolidayEvent()),
        child: const HolidayMasterScreen(),
      )
    },
    {
      'name': 'Leave Master',
      'icon': Icons.time_to_leave,
      'page': const LeaveMasterScreen()
    },
    {'name': 'Add Machine', 'icon': Icons.add, 'page': const MachineMaster()},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "Master", isToHome: true),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 20,
            childAspectRatio: (90 / 50).h,
          ),
          itemCount: cardItems.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Navigate to specific screen
                if (index == 4) {
                  BlocProvider.of<OfficeTimePolicyBloc>(context)
                      .add(OfficeTimePolicyGetAllEvent());
                }
                if (index == 6) {
                  BlocProvider.of<EmployeeMasterBloc>(context)
                      .add(EmployeeMasterGetAllEmployeesEvent());
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => cardItems[index]['page'],
                  ),
                );
              },
              child: Container(
                width: 120,
                height: 50,
                color: colors[index],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      cardItems[index]['icon'],
                      color: Colors.white,
                    ),
                    const SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Text(
                        cardItems[index]['name'],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
