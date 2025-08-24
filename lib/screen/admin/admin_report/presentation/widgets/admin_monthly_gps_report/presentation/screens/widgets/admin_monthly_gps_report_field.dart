import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../global/colors.dart';

class AdminMonthlyGpsReportField extends StatelessWidget {
  const AdminMonthlyGpsReportField({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminMonthlyGpsReportBloc>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10.h),

        // From Date & To Date
        Row(
          children: [
            Expanded(
              child: AppConstants.customTextField(
                hint: "From Date",
                controller: gpsContr.fromDateController,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                isReadOnly: true,
                onTap: () => gpsContr.add(
                  AdminGetMonthlyGpsDateSelectClickedEvent(
                      index: 0, ctx: context),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: AppConstants.customTextField(
                hint: "To Date",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                controller: gpsContr.toDateController,
                isReadOnly: true,
                onTap: () => gpsContr.add(
                  AdminGetMonthlyGpsDateSelectClickedEvent(
                      index: 1, ctx: context),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 20.h),

        // Convenience Rate & View Report
        Row(
          children: [
            Expanded(
              child: AppConstants.customTextField(
                label: "Convenience Rate",
                hint: "Amount in Number",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                isNumberOnly: true,
                controller: gpsContr.rateController,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: BlocConsumer<AdminMonthlyGpsReportBloc,
                  AdminMonthlyGpsReportState>(
                listener: (context, state) {
                  if (state is AdminMonthlyGpsReportFieldErrorState) {
                    AppConstants.customSnackBar(
                      ctx: context,
                      msg: state.msg,
                      isSuccess: false,
                    );
                  }
                },
                builder: (context, state) {
                  return AppConstants.customSingleButtons(
                    hint: "View Report",
                    height: 40.h,
                    onPressed: () => gpsContr.add(
                      AdminGetMonthlyGpsReportClickedEvent(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),

        // Search by Name (Only for Admin)
        if (AppConstants.userType != "Emp")
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: SearchBar(
              controller: gpsContr.searchController,
              hintText: "Search by Name",
              leading: const Icon(Icons.search, color: Colors.grey),
              backgroundColor: WidgetStateProperty.all(Colors.white),
              elevation: WidgetStateProperty.all(4),
              padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 16),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: const BorderSide(color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: WidgetStateProperty.all(Colors.black26),
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              onChanged: (_) =>
                  gpsContr.add(AdminGetMonthlyGpsReportSearchEvent()),
            ),
          ),
      ],
    );
  }
}
