import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_all_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminMonthlyGpsReportViewAll extends StatelessWidget {
  const AdminMonthlyGpsReportViewAll({super.key});

  @override
  Widget build(BuildContext context) {
    final contr = BlocProvider.of<AdminMonthlyGpsReportBloc>(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.h, vertical: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          border: Border.all(color: Colors.black)),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: contr.monthlyGpsTrackingReportDateWiseOfSelectedUser.length,
        separatorBuilder: (context, index) => const Divider(
          color: Colors.black,
        ),
        itemBuilder: (context, index) {
          final data = contr
              .monthlyGpsTrackingReportDateWiseOfSelectedUser.entries
              .elementAt(index)
              .value;
          return Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              AdminMonthlyGpsReportAllField(
                title: "Date",
                content: " ${data.date}",
                isLong: true,
              ),
              AdminMonthlyGpsReportAllField(
                title: "Total Working Time",
                isLong: true,
                content: " ${data.workingTime} Hours",
              ),
              AdminMonthlyGpsReportAllField(
                title: "Total Distance",
                content:
                    " ${contr.distanceConverter(double.parse("${data.totalDistance}"))} KM",
                isLong: true,
              ),
              // AdminMonthlyGpsReportAllField(
              //   title: "Working Hours",
              //   content: " ${data.workingTime} Hours",
              //   isLong: true,
              // ),
              const SizedBox(
                height: 8,
              ),
            ],
          );
        },
      ),
    );
  }
}
