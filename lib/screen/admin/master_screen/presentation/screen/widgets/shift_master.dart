import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/shift_master/shift_master_state.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/shift_master/add_shift_master.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ShiftMasterScreen extends StatelessWidget {
  const ShiftMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shiftContr = BlocProvider.of<ShiftMasterBloc>(context);
    shiftContr.add(ShiftMasterGetAllShiftEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          shiftContr
            ..add(ShiftMasterClearVaribleEvent())
            ..add(ShiftMasterGetAllHalfDayShiftEvent());
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const AddShiftMaster(),
          ));
        },
        backgroundColor: appColors.primaryColor,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      appBar: AppConstants.customAppBar(ctx: context, title: "Shift Master"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10..h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              BlocConsumer<ShiftMasterBloc, ShiftMasterState>(
                listener: (context, state) {
                  if (state is ShiftMasterGotAllShiftErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is ShiftMasterDeleteErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is ShiftMasterDeleteSuccessState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: true);
                  }
                },
                builder: (context, state) {
                  if (state is ShiftMasterGettingAllShiftState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return shiftContr.shiftMasterList == null ||
                          shiftContr.shiftMasterList!.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final data = shiftContr.shiftMasterList![index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.h),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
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
                                          width: 140.w,
                                          child: Text("Shift Name ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color:
                                                    Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(": ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                        SizedBox(
                                          width: .4.sw,
                                          child: Text("${data["ShiftName"]}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 140.w,
                                          child: Text("Start Time ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color:
                                                    Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(": ${data["Starttime"].toString()}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 140.w,
                                          child: Text("End Time ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color:
                                                    Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(": ${data["Endtime"].toString()}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 140.w,
                                          child: Text("First weekly off Day",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color:
                                                    Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(
                                            ": ${data["FirstOffDay"].toString()}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 140.w,
                                          child: Text("Second Weekly off Day",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color:
                                                    Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(
                                            ": ${data["SecondOffDaytype"].toString()}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 140.w,
                                          child: Text("Second Weekly off Days ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color:
                                                    Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(
                                            ": ${data["SecondWeekOffDays"].toString()}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                            onPressed: () {
                                              shiftContr.add(
                                                  ShiftMasterDeleteClickedEvent(
                                                      id: data["ShiftId"]
                                                          .toString()));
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
                                                                .withOpacity(
                                                                    0.2)),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                10)))),
                                            child: Text(
                                              "Remove",
                                              style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 10.h,
                                        ),
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () {
                                                shiftContr.add(
                                                    ShiftMasterEditClickedEvent(
                                                        data: data));
                                                Navigator.of(context)
                                                    .push(MaterialPageRoute(
                                                  builder: (context) =>
                                                      const AddShiftMaster(),
                                                ));
                                              },
                                              style: ButtonStyle(
                                                  fixedSize:
                                                      WidgetStatePropertyAll(
                                                    Size(120.w, 40.h),
                                                  ),
                                                  backgroundColor:
                                                      const WidgetStatePropertyAll(
                                                    appColors.primaryColor,
                                                  ),
                                                  shape: WidgetStatePropertyAll(
                                                      RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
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
                          separatorBuilder: (context, index) => SizedBox(
                                height: 10.h,
                              ),
                          itemCount: shiftContr.shiftMasterList!.length);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
