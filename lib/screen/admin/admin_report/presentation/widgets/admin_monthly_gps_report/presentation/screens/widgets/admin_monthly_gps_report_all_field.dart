import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/bloc/admin_monthly_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_monthly_gps_report/presentation/screens/admin_monthly_gps_report_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminMonthlyGpsReportAllField extends StatelessWidget {
  final String title;
  final String content;
  final bool? isViewDetailNeeded;
  final bool? isLong;
  final String? empCode;

  const AdminMonthlyGpsReportAllField(
      {super.key,
      required this.title,
      required this.content,
      this.empCode,
      this.isViewDetailNeeded,
      this.isLong});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: isLong == true ? 120.w : 110.w,
          child: Text(title,
              textScaleFactor: 1,
              style: GoogleFonts.roboto(
                fontSize: 12.sp,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              )),
        ),
        Text(" : ",
            textScaleFactor: 1,
            style: GoogleFonts.roboto(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
            )),
        Expanded(
          child: Text(content,
              textScaleFactor: 1,
              style: GoogleFonts.roboto(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
              )),
        ),
        if (isViewDetailNeeded != null && isViewDetailNeeded == true)
          Expanded(
            child: GestureDetector(
              onTap: () {
                BlocProvider.of<AdminMonthlyGpsReportBloc>(context).add(
                    AdminGetMonthlyGpsReportViewDetailsClickedEvent(
                        empCode: empCode.toString()));
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const AdminMonthlyGpsReportView(),
                ));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 20.sp,
                  ),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown, // scales text down if needed
                      child: Text(
                        "View Detail",
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp, // responsive
                        ),
                        overflow: TextOverflow.ellipsis, // optional safety
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
      ],
    );
  }
}
