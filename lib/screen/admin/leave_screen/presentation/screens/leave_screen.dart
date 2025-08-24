import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/screens/widgets/leave_application/presentation/screen/leave_application.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/screens/widgets/leave_approval/presentation/screens/leave_approval.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaveScreen extends StatelessWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "Leaves", isToHome: true),
      body: Padding(
        padding: EdgeInsets.all(10.h),
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => const LeaveApplication(),
              )),
              child: Container(
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                    child: Text("Leave Applications",
                        style: GoogleFonts.roboto(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ))),
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const LeaveApproval(),
                ));
              },
              child: Container(
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                    child: Text("Leave Approval",
                        style: GoogleFonts.roboto(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ))),
              ),
            )
          ],
        ),
      ),
    );
  }
}
