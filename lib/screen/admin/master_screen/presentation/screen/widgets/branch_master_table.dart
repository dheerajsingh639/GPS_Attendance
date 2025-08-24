import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_state.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/branch_master/branch_master.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class BranchMasterTable extends StatelessWidget {
  const BranchMasterTable({super.key});

  @override
  Widget build(BuildContext context) {
    final branchContr = BlocProvider.of<BranchMasterBloc>(context);
    branchContr.add(BranchMastergetAllBranchEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Branch Master"),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          branchContr
            ..add(BranchMasterClearVariableEvent())
            ..add(BranchMasterGetAllCompanyEvent());
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const BranchMasterScreen(),
          ));
        },
        shape: const CircleBorder(),
        backgroundColor: appColors.primaryColor,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: BlocConsumer<BranchMasterBloc, BranchMasterState>(
                listener: (context, state) {
                  if (state is BranchMasterDeleteSuccessState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: true);
                  } else if (state is BranchMasterDeleteErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is BranchMasterGotAllBranchErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  }
                },
                builder: (context, state) {
                  if (state is BranchMasterLoadingAllBranchState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return branchContr.branchList.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          itemBuilder: (context, index) {
                            final data = branchContr.branchList[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 20.h),
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                      bottom: BorderSide(color: Colors.grey),
                                      top: BorderSide(color: Colors.grey),
                                      right: BorderSide(color: Colors.grey),
                                      left: BorderSide(color: Colors.grey)),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 100.w,
                                                  child: Text("Company ID ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                const Text(": "),
                                                SizedBox(
                                                  width: .46.sw,
                                                  child: Text(
                                                      data["CompanyId"]
                                                          .toString(),
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 100.w,
                                                  child: Text("Address ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                const Text(": "),
                                                SizedBox(
                                                  width: .46.sw,
                                                  child: Text(
                                                      "${data["Address"].toString()}",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 100.w,
                                                  child: Text("Branch Name ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                const Text(": "),
                                                SizedBox(
                                                  width: .46.sw,
                                                  child: Text(
                                                      data["Branch_Name"],
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 100.w,
                                                  child: Text("Location ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                const Text(": "),
                                                SizedBox(
                                                  width: .46.sw,
                                                  child: Text(
                                                      "${data["lat"].toString()},${data["log"].toString()}",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 100.w,
                                                  child: Text("Area (In Metre)",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                const Text(": "),
                                                SizedBox(
                                                  width: .46.sw,
                                                  child: Text(
                                                      data["Arera"].toString(),
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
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
                                                branchContr.add(
                                                    BranchMasterDeletedClickedEvent(
                                                        id: data["BranchId"]));
                                              },
                                              style: ElevatedButton.styleFrom(
                                                  fixedSize: Size(120.w, 40.h),
                                                  shape:
                                                      const ContinuousRectangleBorder(
                                                          side: BorderSide(),
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          10))),
                                                  backgroundColor:
                                                      Colors.white),
                                              child: Text(
                                                "Remove",
                                                style: GoogleFonts.roboto(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black),
                                              )),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () async {
                                                branchContr.add(
                                                    BranchMasterEditClickedEvent(
                                                        data: data));
                                                Navigator.of(context)
                                                    .push(MaterialPageRoute(
                                                  builder: (context) =>
                                                      const BranchMasterScreen(),
                                                ));
                                              },
                                              style: ElevatedButton.styleFrom(
                                                  fixedSize: Size(120.w, 40.h),
                                                  shape:
                                                      const ContinuousRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          10))),
                                                  backgroundColor:
                                                      appColors.primaryColor),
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
                                height: 15.h,
                              ),
                          itemCount: branchContr.branchList.length);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
