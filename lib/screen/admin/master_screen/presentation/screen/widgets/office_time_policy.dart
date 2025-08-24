import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/office_time_policy/office_time_policy_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/office_time_policy/screen/add_office_policy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:biometrics/global/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class OfficeTimePolicy extends StatelessWidget {
  const OfficeTimePolicy({super.key});

  @override
  Widget build(BuildContext context) {
    final officeContr = BlocProvider.of<OfficeTimePolicyBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          officeContr.add(OfficeTimePolicyClearVariableEvent());
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const AddOfficePolicy(),
          ));
        },
        backgroundColor: appColors.primaryColor,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Office Time Policy"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              BlocConsumer<OfficeTimePolicyBloc, OfficeTimePolicyState>(
                listener: (context, state) {
                  if (state is OfficeTimePolicyDeleteErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is OfficeTimePolicyDeleteSuccessState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: true);
                  }
                },
                builder: (context, state) {
                  if (state is OfficeTimePolicyGettingAllState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return officeContr.officePolicyList == null ||
                          officeContr.officePolicyList!.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final data = officeContr.officePolicyList?[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 20.h),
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text("Policy Name ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: .36.sw,
                                          child:
                                              Text(data["OfficeTimePolicyName"],
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text("Late Hour ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: .36.sw,
                                          child:
                                              Text(data["LateHour"].toString(),
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text("Early Hour",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: .36.sw,
                                          child:
                                              Text(data["EarlyHour"].toString(),
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text("Present Duration",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: .36.sw,
                                          child: Text(
                                              data["PresentDuration"]
                                                  .toString(),
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 120.w,
                                          child: Text("Half Day Work Hour",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: .36.sw,
                                          child: Text(
                                              data["HalfDayWorkHour"]
                                                  .toString(),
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
                                          width: 120.w,
                                          child: Text("Required Punch",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        Text(
                                            "${data["RequiredPunch"].toString()}",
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
                                            officeContr.add(
                                                OfficeTimePolicyDeleteClickedEvent(
                                                    id: data["OTimePoliceId"]));
                                          },
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  const WidgetStatePropertyAll(
                                                      Colors.white),
                                              fixedSize: WidgetStatePropertyAll(
                                                Size(120.w, 40.h),
                                              ),
                                              shape: WidgetStatePropertyAll(
                                                  RoundedRectangleBorder(
                                                      side: const BorderSide(),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10)))),
                                          child: Text(
                                            "Remove",
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black),
                                          ),
                                        )),
                                        SizedBox(
                                          width: 10.h,
                                        ),
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () {
                                                officeContr.add(
                                                    OfficeTimePolicyEditClickedEvent(
                                                        data: data));
                                                Navigator.of(context)
                                                    .push(MaterialPageRoute(
                                                  builder: (context) =>
                                                      const AddOfficePolicy(),
                                                ));
                                              },
                                              style: ButtonStyle(
                                                  fixedSize:
                                                      WidgetStatePropertyAll(
                                                          Size(120.w, 40.h)),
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
                          itemCount: officeContr.officePolicyList!.length);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
