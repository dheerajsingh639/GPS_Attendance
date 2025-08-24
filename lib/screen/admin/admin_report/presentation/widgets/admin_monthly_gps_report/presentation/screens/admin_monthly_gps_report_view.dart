import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_view/admin_monthly_gps_report_view_all.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_view/admin_monthly_gps_report_view_profile.dart';
import 'package:flutter/material.dart';

class AdminMonthlyGpsReportView extends StatelessWidget {
  const AdminMonthlyGpsReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Gps Tracking Report"),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            AdminMonthlyGpsReportViewProfile(),
            AdminMonthlyGpsReportViewAll(),
          ],
        ),
      ),
    );
  }
}
