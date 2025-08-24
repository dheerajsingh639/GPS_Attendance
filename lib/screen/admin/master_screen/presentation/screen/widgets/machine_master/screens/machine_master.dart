import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/machine_master/machine_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/screen/widgets/machine_master/screens/machine_master_add_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MachineMaster extends StatelessWidget {
  const MachineMaster({super.key});

  @override
  Widget build(BuildContext context) {
    final machineContr = BlocProvider.of<MachineMasterBloc>(context);
    machineContr
      ..add(MachineMasterGetAllMachineEvent())
      ..add(MachineMasterGetAllBranchEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Machines"),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          machineContr.add(MachineMasterVariableClearEvent());
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const MachineMasterAddScreen(),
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
        padding: EdgeInsets.symmetric(horizontal: 8.h),
        child: Column(
          children: [
            Expanded(
              child: BlocConsumer<MachineMasterBloc, MachineMasterState>(
                listener: (context, state) {
                  if (state is MachineMasterGotAllMachineErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is MachineMasterDeleteErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  } else if (state is MachineMasterDeleteSuccessState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: true);
                  }
                },
                builder: (context, state) {
                  if (state is MachineMasterGettingAllMachineState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return machineContr.deviceList.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          itemBuilder: (context, index) {
                            final data = machineContr.deviceList[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 15.h),
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                      bottom: BorderSide(color: Colors.grey),
                                      top: BorderSide(color: Colors.grey),
                                      right: BorderSide(color: Colors.grey),
                                      left: BorderSide(color: Colors.grey)),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(05))),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12.h),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Row(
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
                                                  child: Text("Machine Type ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                Text(": ",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                                SizedBox(
                                                  width: 180.w,
                                                  child: Text(
                                                      data["MachineType"],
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
                                                  width: 110.w,
                                                  child: Text(
                                                      "Machine Serial No ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                Text(": ",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                                SizedBox(
                                                  width: 180.w,
                                                  child: Text(
                                                      "${data["Device_SerialNo"]}",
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
                                                  width: 110.w,
                                                  child: Text("Device Name",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                Text(": ",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                                SizedBox(
                                                  width: 180.w,
                                                  child: Text(
                                                      data["Device_Name"] ?? "",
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
                                                  width: 110.w,
                                                  child: Text("In/Out Mode ",
                                                      style: GoogleFonts.roboto(
                                                        fontSize: 12.sp,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      )),
                                                ),
                                                Text(": ",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                                Text(
                                                    data["Device_In_Out_Mode"] ??
                                                        "",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    // const Divider(),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () {
                                                machineContr.add(
                                                    MachineMasterDeleteClickedEvent(
                                                        data: data));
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
                                                      Colors.white12),
                                              child: Text(
                                                "Remove",
                                                style: GoogleFonts.roboto(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12.sp,
                                                    color: Colors.black),
                                              )),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Expanded(
                                          child: ElevatedButton(
                                              onPressed: () {
                                                machineContr.add(
                                                    MachineMasterEditClickedEvent(
                                                        data: data));

                                                Navigator.of(context)
                                                    .push(MaterialPageRoute(
                                                  builder: (context) =>
                                                      const MachineMasterAddScreen(),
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
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => const SizedBox(
                                height: 20,
                              ),
                          itemCount: machineContr.deviceList.length);
                },
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
          ],
        ),
      ),
    );
  }
}
