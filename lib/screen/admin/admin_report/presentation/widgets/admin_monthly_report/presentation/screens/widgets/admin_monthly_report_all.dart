import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/bloc/admin_monthly_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/screens/admin_employee_monthly_reports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminMonthlyReportAll extends StatelessWidget {
  const AdminMonthlyReportAll({super.key});

  @override
  Widget build(BuildContext context) {
    final adminMonthlyContr = context.read<AdminMonthlyReportBloc>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Monthly Report"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      adminMonthlyContr
                          .add(AdminMonthlyReportMonthDecrementEvent());
                    },
                    icon: const Icon(Icons.arrow_back_ios_new)),
                BlocBuilder<AdminMonthlyReportBloc, AdminMonthlyReportState>(
                  builder: (context, state) {
                    return Text(
                      adminMonthlyContr.selectedMonth,
                      style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w500, fontSize: 14.h),
                    );
                  },
                ),
                IconButton(
                    onPressed: () {
                      adminMonthlyContr
                          .add(AdminMonthlyReportMonthIncrementEvent());
                    },
                    icon: const Icon(Icons.arrow_forward_ios_outlined)),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            SearchBar(
              leading: const Icon(Icons.search, color: Colors.grey),
              hintText: "Search Here",
              controller: adminMonthlyContr.searchController,
              onChanged: (value) {
                adminMonthlyContr.add((AdminMonthlyReportSearchEvent()));
              },
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              elevation: const WidgetStatePropertyAll(3),
              // halka shadow
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 16),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // round look
                  side: const BorderSide(
                      color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: const WidgetStatePropertyAll(Colors.black26),
              // soft shadow color
              overlayColor: const WidgetStatePropertyAll(
                  Colors.transparent),            ),

            SizedBox(
              height: 10.h,
            ),
            Expanded(
              child:
                  BlocBuilder<AdminMonthlyReportBloc, AdminMonthlyReportState>(
                builder: (context, state) {
                  if (state is LoadingAdminMonthlyReportState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return adminMonthlyContr.reportList.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          separatorBuilder: (context, index) => SizedBox(
                                height: 10.h,
                              ),
                          itemCount: adminMonthlyContr.reportList.length,
                          itemBuilder: (context, index) {
                            final data = adminMonthlyContr.reportList[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.h),
                              decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(05)),
                                  border: Border.all(color: Colors.grey)),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.h),
                                child:
                                Row(children: [
                                  Expanded(child: Column(
                                  children: [
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Employee Code",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(" ${data.employeeCode}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Employee Name",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                            child: Text(
                                          " ${data.employeeName}",
                                          style: GoogleFonts.roboto(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Absent",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(
                                              " ${data.outTime.toString()}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Present",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child:
                                              Text(" ${data.inTime.toString()}",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w700,
                                                  )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Paid days",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(
                                              " ${data.hoursWorks.toString()}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Leave-WO-HLD",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(" :",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            )),
                                        Expanded(
                                          child: Text(
                                              " ${data.status != null ? data.status.toString() : ""}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                  ],
                                ),),

                            
                                TextButton(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) => AdminEmployeeMonthlyReports(
                                            selectedMonth: adminMonthlyContr.selectedMonth,
                                            employeeId: data.employeeCode,
                                            employeeName: data.employeeName,
                                          ),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "View Details",
                                      style: GoogleFonts.roboto(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w500,
                                        color: appColors.primaryColor,
                                        decoration: TextDecoration.underline, // Makes it look like a link
                                      ),
                                    ),
                                  ),
                                  
                                ] )
                                
                                
                                 
                              ),
                            );
                          });
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
