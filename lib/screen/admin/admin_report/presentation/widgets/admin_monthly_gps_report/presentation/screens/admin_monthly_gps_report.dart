import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_all.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminMonthlyGpsReport extends StatelessWidget {
  const AdminMonthlyGpsReport({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<AdminMonthlyGpsReportBloc>(context)
        .add(AdminGetMonthlyGpsReportvariableClearEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Gps tracking Report"),
      body: const SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            AdminMonthlyGpsReportField(),
            AdminMonthlyGpsReportAll(),
          ],
        ),
      ),
    );
  }
}
