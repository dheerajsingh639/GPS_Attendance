import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_all_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminMonthlyGpsReportViewProfile extends StatelessWidget {
  const AdminMonthlyGpsReportViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final contr = BlocProvider.of<AdminMonthlyGpsReportBloc>(context);
    final data = contr
        .monthlyGpsTrackingReportDateWiseOfSelectedUser.entries.first.value;
    return Padding(
      padding: EdgeInsets.all(8.0.w),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.h, vertical: 10.h),
              padding: EdgeInsets.only(left: 20.h, right: 70.h),
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  border: Border.all(color: Colors.black)),
              child: Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  AdminMonthlyGpsReportAllField(
                    title: "Emp Code",
                    isLong: true,
                    content: data.empCode,
                  ),
                  AdminMonthlyGpsReportAllField(
                    isLong: true,
                    title: "Name",
                    content: data.name,
                  ),
                  AdminMonthlyGpsReportAllField(
                    isLong: true,
                    title: "Dept/Designation",
                    content: "${data.dept} / ${data.designation}",
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
              right: 0,
              top: 5.w,
              child: Container(
                height: 80.w,
                width: 80.w,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  shape: BoxShape.circle,
                  // image: DecorationImage(
                  //   image: NetworkImage(ApiConstants.baseImageUrl + data.image),
                  // ),
                ),
                child: ClipOval(
                  child: Image.network(
                    ApiConstants.baseImageUrl + data.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      assetsImage().userImageIcon,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ))
        ],
      ),
    );
  }
}
