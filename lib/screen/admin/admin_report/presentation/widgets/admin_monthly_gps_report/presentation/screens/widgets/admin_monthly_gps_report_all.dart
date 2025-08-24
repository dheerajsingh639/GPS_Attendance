import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/widgets/admin_monthly_gps_report_all_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminMonthlyGpsReportAll extends StatelessWidget {
  const AdminMonthlyGpsReportAll({super.key});

  @override
  Widget build(BuildContext context) {
    final contr = BlocProvider.of<AdminMonthlyGpsReportBloc>(context);
    return Column(
      children: [
        BlocBuilder<AdminMonthlyGpsReportBloc, AdminMonthlyGpsReportState>(
          builder: (context, state) {
            if (state is AdminMonthlyGpsReportLoadingReportState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return contr.monthlyGpsTrackingReport.isEmpty
                ? const Center(
                    child: Text("No Data"),
                  )
                : ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 10.h),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    separatorBuilder: (context, index) => SizedBox(
                      height: 10.h,
                    ),
                    itemCount: contr.monthlyGpsTrackingReport.length,
                    itemBuilder: (context, index) {
                      final data = contr.monthlyGpsTrackingReport[index];
                      return Stack(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 5.h, vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(15)),
                                border: Border.all(color: Colors.black)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.h),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  AdminMonthlyGpsReportAllField(
                                    title: "Employee Code",
                                    content: "${data.empCode}",
                                  ),
                                  AdminMonthlyGpsReportAllField(
                                    title: "Name",
                                    content: "${data.name}",
                                  ),
                                  AdminMonthlyGpsReportAllField(
                                    title: "Dept/Designation",
                                    content:
                                        "${data.dept} / ${data.designation}",
                                  ),
                                  // AdminMonthlyGpsReportAllField(
                                  //   title: "Total Travel Time",
                                  //   content: " ${data.time}",
                                  // ),
                                  AdminMonthlyGpsReportAllField(
                                    title: "Total Distance",
                                    content: "${data.totalDistance}",
                                  ),
                                  AdminMonthlyGpsReportAllField(
                                    title: "Toatal Travel Time",
                                    content: "${data.workingTime} Hours",
                                  ),
                                  AdminMonthlyGpsReportAllField(
                                    isViewDetailNeeded: true,
                                    title: "Convience Amt",
                                    empCode: data.empCode,
                                    content: "${data.convienceAmt}",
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
                            top: 0,
                            child: CircleAvatar(
                              radius: 35.r,
                              backgroundColor: Colors.black,
                              child: CircleAvatar(
                                // backgroundImage: NetworkImage(
                                //     ApiConstants.baseImageUrl + data.image),
                                backgroundColor: Colors.white,
                                radius: 34.r,
                                child: Container(
                                  height: 66.r,
                                  width: 66.r,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle),
                                  child: Image.network(
                                    ApiConstants.baseImageUrl + data.image,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      assetsImage().userImageIcon,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
          },
        ),
      ],
    );
  }
}
