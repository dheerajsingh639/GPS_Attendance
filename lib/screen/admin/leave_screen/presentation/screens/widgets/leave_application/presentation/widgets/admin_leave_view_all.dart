import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/leave_screen/presentation/bloc/admin_leave_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminLeaveViewAll extends StatelessWidget {
  const AdminLeaveViewAll({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<AdminLeaveBloc>(context);
    leaveContr.add(AdminGetAllLeaveEvent(type: 0));

    return BlocConsumer<AdminLeaveBloc, AdminLeaveState>(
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
        } else if (state is AdminLeaveFieldErrorState) {
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: false);
        } else if (state is AdminLeaveApplyLeaveSuccessState) {
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: true);
        } else if (state is AdminLeaveApplyLeaveErrorState) {
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: false);
        }
      },
      builder: (context, state) {
        if (state is AdminLeaveLoadingState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        return leaveContr.leaveList.isEmpty
            ? const Center(child: Text("No data"))
            : ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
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
                            border:
                                Border.all(color: Colors.grey.withOpacity(0.3)),
                            borderRadius: BorderRadius.circular(15)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 20.h,
                            ),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text("Employee Name ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 13.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Text(data["EmpName"],
                                              style: GoogleFonts.roboto(
                                                fontSize: 13.sp,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text("Department",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 13.sp,
                                                  color: Colors.black,
                                                )),
                                          ),
                                          Text(data["Dept_name"],
                                              style: GoogleFonts.roboto(
                                                fontSize: 13.sp,
                                                color: Colors.black,                                                fontWeight: FontWeight.w600,
                                              )),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text("Leave Type",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 13.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Text(data["LTypeName"],
                                              style: GoogleFonts.roboto(
                                                fontSize: 13.sp,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text("From Date",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 13.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Text(data["Fromdate"],
                                              style: GoogleFonts.roboto(
                                                fontSize: 13.sp,
                                                color: Colors.black,                                                fontWeight: FontWeight.w600,
                                              )),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text("To Date ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 13.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Text(data["todate"],
                                              style: GoogleFonts.roboto(
                                                fontSize: 13.sp,
                                                color: Colors.black,                                                fontWeight: FontWeight.w600,
                                              )),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text("Status",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 13.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                )),
                                          ),
                                          Text(data["ApprovedStatus"],
                                              style: GoogleFonts.roboto(
                                                fontSize: 13.sp,
                                                color: data["ApprovedStatus"] ==
                                                        "UnApproved"
                                                    ? Colors.red
                                                    : Colors.green,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ],
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            // data["ApprovedStatus"] == "UnApproved"
                            //     ? Row(
                            //         mainAxisAlignment:
                            //             MainAxisAlignment.spaceAround,
                            //         children: [
                            //           ElevatedButton(
                            //               onPressed: () {
                            //                 leaveContr.add(
                            //                   AdminHandleLeaveEvent(
                            //                       id: data["Rwid"], num: 1),
                            //                 );
                            //               },
                            //               style: ButtonStyle(
                            //                   backgroundColor:
                            //                       const WidgetStatePropertyAll(
                            //                           Color.fromRGBO(
                            //                               232, 88, 31, 1)),
                            //                   shape: WidgetStatePropertyAll(
                            //                       RoundedRectangleBorder(
                            //                           borderRadius:
                            //                               BorderRadius
                            //                                   .circular(
                            //                                       10)))),
                            //               child: Text(
                            //                 'Approve',
                            //                 style: GoogleFonts.roboto(
                            //                     color: Colors.white),
                            //               )),
                            //           SizedBox(
                            //             width: 10.h,
                            //           ),
                            //           ElevatedButton(
                            //               onPressed: () {
                            //                 leaveContr.add(
                            //                   AdminHandleLeaveEvent(
                            //                       id: data["Rwid"], num: 0),
                            //                 );
                            //               },
                            //               style: ButtonStyle(
                            //                   backgroundColor:
                            //                       const WidgetStatePropertyAll(
                            //                           Colors.white),
                            //                   shape: WidgetStatePropertyAll(
                            //                       RoundedRectangleBorder(
                            //                           side: BorderSide(
                            //                               color: Colors.black
                            //                                   .withOpacity(
                            //                                       0.2)),
                            //                           borderRadius:
                            //                               BorderRadius
                            //                                   .circular(
                            //                                       10)))),
                            //               child: Text(
                            //                 'Reject',
                            //                 style: GoogleFonts.roboto(
                            //                     color: Colors.black),
                            //               )),
                            //           SizedBox(
                            //             width: 10.h,
                            //           ),
                            //           ElevatedButton(
                            //               onPressed: () {
                            //                 leaveContr.add(
                            //                   AdminHandleLeaveEvent(
                            //                       id: data["Rwid"], num: 2),
                            //                 );
                            //               },
                            //               style: ButtonStyle(
                            //                   backgroundColor:
                            //                       const WidgetStatePropertyAll(
                            //                           Colors.white),
                            //                   shape: WidgetStatePropertyAll(
                            //                       RoundedRectangleBorder(
                            //                           side: BorderSide(
                            //                               color: Colors.black
                            //                                   .withOpacity(
                            //                                       0.2)),
                            //                           borderRadius:
                            //                               BorderRadius
                            //                                   .circular(
                            //                                       10)))),
                            //               child: Text(
                            //                 'Delete',
                            //                 style: GoogleFonts.roboto(
                            //                     color: Colors.black),
                            //               )),
                            //         ],
                            //       )
                            //     : const SizedBox(),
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
    );
  }
}
