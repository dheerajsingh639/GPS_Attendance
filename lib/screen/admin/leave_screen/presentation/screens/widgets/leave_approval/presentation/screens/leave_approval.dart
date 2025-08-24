import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/bloc/admin_leave_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaveApproval extends StatelessWidget {
  const LeaveApproval({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<AdminLeaveBloc>(context);
    leaveContr.add(AdminGetAllLeaveEvent(type: 0));
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Leave Approval"),
      body: Column(
        children: [
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.h),
            child: SearchBar(
              hintText: "Search Here",
              leading: const Icon(Icons.search, color: Colors.grey),
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              elevation: const WidgetStatePropertyAll(3),
              // halka shadow
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 16),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // round look
                  side: const BorderSide(
                      color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: const WidgetStatePropertyAll(Colors.black26),
              // soft shadow color
              overlayColor: const WidgetStatePropertyAll(
                  Colors.transparent), // tap pe no highlight
            ),
          ),

          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.h),
            child: Material(
              elevation: 5,
              borderRadius: const BorderRadius.all(Radius.circular(25)),
              child: Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(25))),
                  child: BlocConsumer<AdminLeaveBloc, AdminLeaveState>(
                    listener: (context, state) {
                      if (state is AdminLeaveLoadedErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      }
                    },
                    builder: (context, state) {
                      return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(
                            leaveContr.tabBarTitle.length,
                            (index) => SizedBox(
                              width: 110.w,
                              child: TextButton(
                                  onPressed: () {
                                    leaveContr.add(
                                        AdminLeaveTabIndexChangedEvent(
                                            index: index));
                                  },
                                  style: ButtonStyle(
                                      backgroundColor:
                                          leaveContr.tabBarIndex == index
                                              ? const WidgetStatePropertyAll(
                                                  appColors.primaryColor)
                                              : const WidgetStatePropertyAll(
                                                  Colors.transparent)),
                                  child: Text(
                                    leaveContr.tabBarTitle[index],
                                    style: GoogleFonts.roboto(
                                        color: leaveContr.tabBarIndex == index
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: 12.h,
                                        fontWeight: FontWeight.w500),
                                  )),
                            ),
                          ));
                    },
                  )),
            ),
          ),
          Expanded(
            child: BlocConsumer<AdminLeaveBloc, AdminLeaveState>(
              listener: (context, state) {
                if (state is AdminLeaveLoadedErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is AdminHandleLeaveErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is AdminHandleLeaveState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                }
              },
              builder: (context, state) {
                if (state is AdminLeaveLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return leaveContr.leaveList.isEmpty
                    ? Padding(
                      padding: const EdgeInsets.only(top :16),
                      child: const Text("No data"),
                    )
                    : ListView.separated(
                        itemBuilder: (context, index) {
                          final data = leaveContr.leaveList[index];
                          return Column(
                            children: [
                              SizedBox(
                                height: 20.h,
                              ),
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.symmetric(horizontal: 15.h),
                                padding: EdgeInsets.symmetric(horizontal: 20.h),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.grey.withOpacity(0.3)),
                                    borderRadius: BorderRadius.circular(15)),
                                // height: 180.h,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 110.w,
                                                    child: Text(
                                                        "Employee Name ",
                                                        style:
                                                            GoogleFonts.roboto(
                                                          fontSize: 13.sp,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                  SizedBox(
                                                    width: 200.w,
                                                    child: Text(data["EmpName"],
                                                        style:
                                                            GoogleFonts.roboto(
                                                              fontSize: 13.sp,
                                                              color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 110.w,
                                                    child: Text("Department",
                                                        style:
                                                            GoogleFonts.roboto(
                                                              fontSize: 13.sp,
                                                              color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                  Text(data["Dept_name"],
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 13.sp,
                                                        color: Colors.black,                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 110.w,
                                                    child: Text("Leave Type",
                                                        style:
                                                            GoogleFonts.roboto(
                                                              fontSize: 13.sp,
                                                              color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                  Text(data["LTypeName"],
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 13.sp,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 110.w,
                                                    child: Text("From Date",
                                                        style:
                                                            GoogleFonts.roboto(
                                                              fontSize: 13.sp,
                                                              color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                  Text(data["Fromdate"],
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 13.sp,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 110.w,
                                                    child: Text("To Date ",
                                                        style:
                                                            GoogleFonts.roboto(
                                                              fontSize: 13.sp,
                                                              color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                  Text(data["todate"],
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 13.sp,
                                                        color: Colors.black,                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 110.w,
                                                    child: Text("Status",
                                                        style:
                                                            GoogleFonts.roboto(
                                                              fontSize: 13.sp,
                                                              color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        )),
                                                  ),
                                                  Text(data["ApprovedStatus"],
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 13.sp,
                                                        color:
                                                            data["ApprovedStatus"] ==
                                                                    "UnApproved"
                                                                ? Colors.red
                                                                : Colors.green,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ],
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    data["ApprovedStatus"] == "UnApproved"
                                        ? Row(
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              leaveContr.add(AdminHandleLeaveEvent(id: data["Rwid"], num: 1));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: appColors.primaryColor,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              padding: EdgeInsets.symmetric(vertical: 12.h),
                                            ),
                                            child: FittedBox(
                                              child: Text(
                                                'Approve',
                                                style: GoogleFonts.roboto(color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              leaveContr.add(AdminHandleLeaveEvent(id: data["Rwid"], num: 0));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.white,
                                              side: BorderSide(color: Colors.black.withOpacity(0.2)),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              padding: EdgeInsets.symmetric(vertical: 12.h),
                                            ),
                                            child: FittedBox(
                                              child: Text(
                                                'Reject',
                                                style: GoogleFonts.roboto(color: Colors.black),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              leaveContr.add(AdminHandleLeaveEvent(id: data["Rwid"], num: 2));
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.white,
                                              side: BorderSide(color: Colors.black.withOpacity(0.2)),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              padding: EdgeInsets.symmetric(vertical: 12.h),
                                            ),
                                            child: FittedBox(
                                              child: Text(
                                                'Delete',
                                                style: GoogleFonts.roboto(color: Colors.black),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                        : const SizedBox(),
                                    SizedBox(
                                      height: 10.h,
                                    )
                                  ],
                                ),
                              )
                            ],
                          );
                        },
                        separatorBuilder: (context, index) => const SizedBox(),
                        itemCount: leaveContr.leaveList.length);
              },
            ),
          ),
        ],
      ),
    );
  }
}
