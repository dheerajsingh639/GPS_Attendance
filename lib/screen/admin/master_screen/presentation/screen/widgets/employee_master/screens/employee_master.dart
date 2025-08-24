import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/home_screen/presentation/bloc/admin_home_screen_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_state.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/employee_master/screens/edit_employee.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class EmployeeMaster extends StatelessWidget {
  const EmployeeMaster({super.key, required this.isFromHome});

  final bool isFromHome;

  @override
  Widget build(BuildContext context) {
    final empContr = BlocProvider.of<EmployeeMasterBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "Employees", isToHome: isFromHome),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          empContr.add(EmployeeMasterClearVariableEvent());
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const EmployeeEditScreen(
              isHome: false,
            ),
          ));
        },
        shape: const CircleBorder(),
        backgroundColor: appColors.primaryColor,
        child: const Icon(
          Icons.group_add_outlined,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 7.h),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              child: SearchBar(
                controller: empContr.searchController,
                hintText: "Search here",
                leading: const Icon(Icons.search, color: Colors.grey),
                onChanged: (value) =>
                    empContr.add(EmployeeMasterSearchEmployeesEvent()),
                backgroundColor: const WidgetStatePropertyAll(Colors.white),
                elevation: const WidgetStatePropertyAll(3),
                // halka shadow
                padding: const WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 16),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30), // rounded look
                    side: const BorderSide(
                        color: appColors.primaryColor, width: 1),
                  ),
                ),
                shadowColor: const WidgetStatePropertyAll(Colors.black26),
                // shadow ka color
                overlayColor: const WidgetStatePropertyAll(
                    Colors.transparent), // tap pe no color
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Expanded(
              child: BlocConsumer<EmployeeMasterBloc, EmployeeMasterState>(
                listener: (context, state) {
                  if (state is EmployeeMasterGotErrorAllEmployeesState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is EmployeeMasterDeleteErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is EmployeeMasterDeleteSuccessState) {
                    BlocProvider.of<AdminHomeScreenBloc>(context)
                        .add(AdminHomeScreenGetEmployeesCountEvent());
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: true);
                  } else if (state is EmployeeMasterEditLoadingState) {
                    AppConstants.customSnackBar(
                        ctx: context,
                        msg: "Please wait ...",
                        isSuccess: false,
                        isWarning: true);
                  }
                },
                builder: (context, state) {
                  if (state is EmployeeMasterGettingAllEmployeesState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return empContr.employeeList.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          itemBuilder: (context, index) {
                            final data = empContr.employeeList[index];
                            // ////print("data =$data");
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 15.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 13.h, vertical: 10.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 35.h,
                                          backgroundColor: Colors.grey.shade200,
                                          child: ClipOval(
                                            child: data["Imagepath"] == null
                                                ? Icon(Icons.person, size: 35)
                                                : Image.network(
                                              "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                              fit: BoxFit.cover,
                                              width: 70,
                                              height: 70,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Icon(Icons.person, size: 35, color: Colors.grey);
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.h),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              buildLabelValueRow("Emp Name", data["EmpName"]),
                                              SizedBox(height: 4.h),
                                              buildLabelValueRow("Emp Code", data["EmpCode"]),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 18.h),
                                    buildLabelValueRow("Biometrics ID", data["CardNo"], labelWidth: 95.w),
                                    buildLabelValueRow("Company Name", data["CompanyName"], labelWidth: 95.w),
                                    buildLabelValueRow("Branch", data["Branch_Name"], labelWidth: 95.w),
                                    buildLabelValueRow("Department", data["Dept_Name"], labelWidth: 95.w),
                                    buildLabelValueRow("Designation", data["Desig_Name"], labelWidth: 95.w),
                                    buildLabelValueRow("Shift", data["shiftcode"], labelWidth: 95.w),
                                    SizedBox(height: 10.h),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              empContr.add(EmployeeMasterDeleteClickedEvent(id: data["empid"]));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: Size(0, 40.h),
                                              backgroundColor: Colors.white12,
                                              shape: ContinuousRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                            ),
                                            child: FittedBox(
                                              child: Text(
                                                "Remove",
                                                style: GoogleFonts.roboto(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.sp,
                                                    color: Colors.black),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              Navigator.of(context).push(MaterialPageRoute(
                                                  builder: (context) => const EmployeeEditScreen(isHome: false)));
                                              empContr.add(EmployeeMasterEditClickedEvent(data: data));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: Size(0, 40.h),
                                              backgroundColor: appColors.primaryColor,
                                              shape: ContinuousRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                            ),
                                            child: FittedBox(
                                              child: Text(
                                                "Edit",
                                                style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),
                                  ],
                                ),
                              ),
                            );
                            },
                          separatorBuilder: (context, index) => const SizedBox(
                                height: 20,
                              ),
                          itemCount: empContr.employeeList.length);
                },
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
          ],
        ),
      ),
    );
  }
  Widget buildLabelValueRow(String label, String value, {double? labelWidth}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth ?? 80.w,
            child: Text(
              label,
              style: GoogleFonts.roboto(
                fontSize: 12.sp,
                color: Colors.black.withOpacity(0.5),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            ": ",
            style: GoogleFonts.roboto(
              fontSize: 12.sp,
              color: Colors.black.withOpacity(0.5),
              fontWeight: FontWeight.w600,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.roboto(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
