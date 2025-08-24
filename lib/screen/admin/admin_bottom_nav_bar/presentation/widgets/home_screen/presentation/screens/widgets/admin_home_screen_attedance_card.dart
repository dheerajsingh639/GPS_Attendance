import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../../../../global/colors.dart';
import '../../../../../../../admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_bloc.dart';
import '../../../../../../../admin_report/presentation/widgets/admin_daily_report/presentation/bloc/admin_daily_reports_event.dart';
import '../../../../../../../admin_report/presentation/widgets/admin_daily_report/presentation/screens/admin_daily_report.dart';
import '../../../../../../../master_screen/presentation/bloc/employee_master/employee_master_bloc.dart';
import '../../../../../../../master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import '../../../../../../../master_screen/presentation/screen/widgets/employee_master/screens/employee_master.dart';
import '../../bloc/admin_home_screen_bloc.dart';

class AdminHomeScreenAttedanceCard extends StatelessWidget {
  const AdminHomeScreenAttedanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final homeContr = context.read<AdminHomeScreenBloc>();
    final reportContr = context.read<AdminDailyReportsBloc>();

    final List<IconData> icons = [
      Icons.people,
      Icons.calendar_today,
      Icons.pie_chart,
      Icons.access_time,
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // 🔹 Responsive columns depending on width
        int crossAxisCount =
        (constraints.maxWidth ~/ 180).clamp(2, 4); // 2–4 columns
        double aspectRatio = constraints.maxWidth < 330 ? 1.2 : 1.6;

        return GridView.builder(
          itemCount: homeContr.attendaceTitle.length - 1,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: aspectRatio,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => _handleCardTap(context, index, reportContr),
              child: _AttendanceCard(
                title: homeContr.attendaceTitle[index],
                index: index,
                icon: icons[index % icons.length],
              ),
            );
          },
        );
      },
    );
  }

  void _handleCardTap(
      BuildContext context, int index, AdminDailyReportsBloc reportContr) {
    if (index == 0) {
      context.read<EmployeeMasterBloc>().add(
        EmployeeMasterGetAllEmployeesEvent(),
      );
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const EmployeeMaster(isFromHome: true),
        ),
      );
    } else {
      final reportIndex = (index != 3) ? index - 1 : index;
      reportContr.add(AdminDailyReportClickedEvent(index: reportIndex));
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AdminDailyReport(isFromHome: true),
        ),
      );
    }
  }
}

class _AttendanceCard extends StatelessWidget {
  final String title;
  final int index;
  final IconData icon;

  const _AttendanceCard({
    required this.title,
    required this.index,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // 🔹 Responsive font and icon sizes
    double iconSize = screenWidth < 300 ? 14.sp : 18.sp;
    double titleSize = screenWidth < 300 ? 14.sp : 14.sp;
    double valueSize = screenWidth < 300 ? 16.sp : 18.sp;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: appColors.orangeShade,
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 6),
          ),
          const BoxShadow(
            color: Colors.white,
            offset: Offset(-2, -2),
          ),
        ],
        border: Border.all(
          color: appColors.primaryColor,
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: appColors.orangeRed,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: iconSize,
              ),
            ),
            SizedBox(height: 6.h),

            Text(
              title,
              style: GoogleFonts.roboto(
                fontSize: titleSize,
                fontWeight: FontWeight.w700,
                color: Colors.grey[800],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 4.h),

            BlocBuilder<AdminHomeScreenBloc, AdminHomeScreenState>(
              builder: (context, state) {
                final isLoading = state.isLoading;
                final details = state.attendanceDetails;
                final isValid = index < details.length;

                if (isLoading) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      height: 16.h,
                      width: 40.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  );
                }

                return Text(
                  isValid ? details[index] : "-",
                  style: GoogleFonts.roboto(
                    color: appColors.primaryColor,
                    fontSize: valueSize,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
