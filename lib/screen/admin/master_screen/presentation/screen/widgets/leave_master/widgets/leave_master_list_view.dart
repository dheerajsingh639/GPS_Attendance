import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/leave_master/leave_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/leave_master/screens/leave_master_add_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeaveMasterListView extends StatelessWidget {
  const LeaveMasterListView({super.key});

  @override
  Widget build(BuildContext context) {
    final leaveContr = BlocProvider.of<LeaveMasterBloc>(context);

    return BlocConsumer<LeaveMasterBloc, LeaveMasterState>(
      listener: (context, state) {
        if (state is LeaveMasterGotLeaveErrorState) {
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: false);
        } else if (state is LeaveMasterDeleteErrorState) {
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: false);
        } else if (state is LeaveMasterDeleteSuccessState) {
          AppConstants.customSnackBar(
              ctx: context, msg: state.msg, isSuccess: true);
        }
      },
      builder: (context, state) {
        if (state is LeaveMasterGettingLeaveState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        return leaveContr.leaveList == null || leaveContr.leaveList!.isEmpty
            ? const Center(
                child: Text("No Data"),
              )
            : ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final data = leaveContr.leaveList![index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 20.h),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10))),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 13.h),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 100.w,
                                child: Text("Leave Name ",
                                    style: GoogleFonts.roboto(
                                      fontSize: 12.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    )),
                              ),
                              Text(
                                ":",
                                style: GoogleFonts.roboto(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                " ${data["LTypeName"].toString()}",
                                style: GoogleFonts.roboto(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 100.w,
                                child: Text(
                                  "Leave ID ",
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    color: Colors.black.withOpacity(0.5),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                ": ${data["LeaveTypeID"].toString()}",
                                style: GoogleFonts.roboto(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 100.w,
                                child: Text("Leave Code ",
                                    style: GoogleFonts.roboto(
                                      fontSize: 12.sp,
                                      color: Colors.black.withOpacity(0.5),
                                      fontWeight: FontWeight.w600,
                                    )),
                              ),
                              Text(
                                ": ${data["LtypeCode"].toString()}",
                                style: GoogleFonts.roboto(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                    onPressed: () {
                                      leaveContr.add(
                                          LeaveMasterDeleteClickedEvent(
                                              id: data['LeaveTypeID']));
                                    },
                                    style: ButtonStyle(
                                        fixedSize: WidgetStatePropertyAll(
                                          Size(120.w, 40.h),
                                        ),
                                        backgroundColor:
                                            const WidgetStatePropertyAll(
                                                Colors.white),
                                        shape: WidgetStatePropertyAll(
                                            RoundedRectangleBorder(
                                                side: BorderSide(
                                                    color: Colors.black
                                                        .withOpacity(0.2)),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        10)))),
                                    child: Text(
                                      "Remove",
                                      style: GoogleFonts.roboto(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black),
                                    )),
                              ),
                              SizedBox(
                                width: 10.h,
                              ),
                              Expanded(
                                child: ElevatedButton(
                                    onPressed: () {
                                      leaveContr.add(
                                          LeaveMasterEditClickedEvent(
                                              data: data));
                                      Navigator.of(context)
                                          .push(MaterialPageRoute(
                                        builder: (context) =>
                                            const LeaveMasterAddScreen(),
                                      ));
                                    },
                                    style: ButtonStyle(
                                        fixedSize: WidgetStatePropertyAll(
                                          Size(120.w, 40.h),
                                        ),
                                        backgroundColor:
                                            const WidgetStatePropertyAll(
                                          appColors.primaryColor,
                                        ),
                                        shape: WidgetStatePropertyAll(
                                            RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        10)))),
                                    child: Text(
                                      "Edit",
                                      style: GoogleFonts.roboto(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white),
                                    )),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(
                      height: 20,
                    ),
                itemCount: leaveContr.leaveList!.length);
      },
    );
  }
}
