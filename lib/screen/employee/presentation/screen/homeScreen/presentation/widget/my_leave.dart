import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MyLeaveScreen extends StatefulWidget {
  const MyLeaveScreen({super.key});

  @override
  _MyLeaveScreenState createState() => _MyLeaveScreenState();
}

class _MyLeaveScreenState extends State<MyLeaveScreen> {
  bool showApproval = false;

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "My Leaves"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
            builder: (context, state) {
              if (state is GettingEmployeeLeaveRecordState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Column(
                children: [
                  SizedBox(height: 80.h),
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 200.w,
                          height: 200.w,
                          child: CircularProgressIndicator(
                            backgroundColor: Colors.grey.shade300,
                            value: homeContr.employeeTotalLeave != 0
                                ? ((homeContr.employeeTotalLeave -
                                        homeContr.employeeUsedLeave) /
                                    homeContr.employeeTotalLeave)
                                : 0, // indicator
                            strokeWidth: 10.w,
                          ),
                        ),
                        Text(
                          textAlign: TextAlign.center,
                          homeContr.employeeTotalLeave != 0
                              ? "Balance:\n ${(homeContr.employeeTotalLeave - homeContr.employeeUsedLeave)}"
                              : "Balance:\n0",
                          style: TextStyle(
                              fontSize: 24.sp, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text('Total Leaves',
                              style: TextStyle(fontSize: 18.sp)),
                          Text(homeContr.employeeTotalLeave.toString(),
                              style: TextStyle(fontSize: 18.sp)),
                        ],
                      ),
                      Column(
                        children: [
                          Text('Leaves Used',
                              style: TextStyle(fontSize: 18.sp)),
                          Text(homeContr.employeeUsedLeave.toString(),
                              style: TextStyle(fontSize: 18.sp)),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        homeContr.employeeLeaveRecord.length,
                        (index) {
                          final data = homeContr.employeeLeaveRecord;
                          return _buildLeaveIndicator(
                              data[index].leaveType,
                              data[index].total,
                              data[index].used,
                              index % 2 == 0 ? Colors.blue : Colors.red);
                        },
                      )),
                  SizedBox(height: 40.h),
                  Container(
                    height: 70.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildTabButton('Approval', showApproval, () {
                          setState(() {
                            showApproval = true;
                          });
                        }),
                        _buildTabButton('Leave History', !showApproval, () {
                          setState(() {
                            showApproval = false;
                          });
                        }),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: homeContr.leaveHistory.length,
                    itemBuilder: (context, index) {
                      final data = homeContr.leaveHistory[index];

                      return ListTile(
                        shape: const ContinuousRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            side: BorderSide(color: Colors.grey)),
                        title: SizedBox(
                          width: 70.w,
                          child: RichText(
                              text: TextSpan(
                                  text: data["LTypeName"],
                                  style: GoogleFonts.roboto(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                  children: [
                                TextSpan(
                                    text:
                                        " From ${data["Fromdate"]} To ${data["todate"]}",
                                    style: GoogleFonts.roboto(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w400))
                              ])),
                        ),
                        subtitle: Text(data["ApplicationDate"]),
                        trailing: showApproval
                            ? data["ApprovedStatus"] == "Approved"
                                ? Container(
                                    width: 60.w,
                                    height: 25.h,
                                    decoration: const BoxDecoration(
                                        color: Colors.green,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20))),
                                    child: Center(
                                        child: Text(
                                      data["ApprovedStatus"],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 7.sp,
                                      ),
                                    )),
                                  )
                                : Container(
                                    width: 60.w,
                                    height: 25.h,
                                    decoration: const BoxDecoration(
                                        color: Colors.white,
                                        border: Border(
                                            bottom: BorderSide(),
                                            left: BorderSide(),
                                            right: BorderSide(),
                                            top: BorderSide()),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20))),
                                    child: Center(
                                        child: Text(
                                      data["ApprovedStatus"],
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 7.sp,
                                          fontWeight: FontWeight.bold),
                                    )),
                                  )
                            : const SizedBox(),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      height: 5.h,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLeaveIndicator(
      String leaveType, double total, double used, Color color) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 50.w,
              height: 50.w,
              child: CircularProgressIndicator(
                backgroundColor: Colors.grey.shade300,
                value: (total - used) / total,
                strokeWidth: 5.w,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            Text(
              '${total - used}',
              style: TextStyle(fontSize: 12.sp),
            ),
          ],
        ),
        SizedBox(height: 5.h),
        Text(leaveType, style: TextStyle(fontSize: 12.sp)),
      ],
    );
  }

  Widget _buildTabButton(
      String label, bool isSelected, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 150.w,
        height: 50.h,
        decoration: BoxDecoration(
          color: isSelected ? appColors.primaryColor : Colors.grey[300],
          borderRadius: BorderRadius.circular(30.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 20.w),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
