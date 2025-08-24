import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_daily_report/presentation/screens/admin_daily_report.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/screens/admin_gps_punch.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/screens/admin_gps_report.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/admin_monthly_gps_report.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_report/presentation/screens/admin_monthly_report.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_salary_report/presentation/screens/admin_salary_report.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminReport extends StatelessWidget {
  const AdminReport({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> reportItems = [
      {"Daily Report": assetsImage().dailyReportIcon},
      {"Monthly Report": assetsImage().monthlyIcon},
      {"GPS Report": assetsImage().gpsReportsIcon},
      {"Salary Report": assetsImage().salaryIcon},
      {"Approve Gps Punch": assetsImage().gpsNavigatorIcon},
      {"GPS Tracking Report": assetsImage().gpsTrackingIcon},
    ];

    List<Widget> reportPages = [
      AdminDailyReport(
        isFromHome: false,
      ),
      const AdminMonthlyReport(),
      const AdminGpsReport(),
      const AdminSalaryReport(),
      const AdminGpsPunch(),
      const AdminMonthlyGpsReport()
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "Reports", isToHome: true),
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.all(20.h),
            child: Column(
                children: List.generate(
              reportItems.length,
              (index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 10.h),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(10)),
                  child: GestureDetector(
                    onTap: () {
                      if (index == 0) {
                        context
                            .read<AdminDailyReportsBloc>()
                            .add(GetAdminDailyPresentReportEvent());
                        // } else if (index == 2) {
                        //   BlocProvider.of<AdminGpsReportBloc>(context)
                        //       .add(GetAdminGpsReportAllEmployeesEvent());
                      }
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => reportPages[index],
                      ));
                    },
                    child: ListTile(
                      leading: Image.asset(
                        reportItems[index].entries.first.value,
                        width: 35,
                        height: 35,
                      ),
                      title: Text(
                        reportItems[index].entries.first.key,
                        style: GoogleFonts.roboto(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}
