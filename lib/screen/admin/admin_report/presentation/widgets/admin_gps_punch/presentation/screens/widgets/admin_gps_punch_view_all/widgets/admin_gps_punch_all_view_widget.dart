import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_punch/presentation/bloc/admin_gps_punch_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../../../../../global/images.dart';

class AdminGpsPunchAllViewWidget extends StatelessWidget {
  const AdminGpsPunchAllViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminGpsPunchBloc>(context);
    return BlocBuilder<AdminGpsPunchBloc, AdminGpsPunchState>(
      builder: (context, state) {
        return Column(
          children: List.generate(
            gpsContr.gpsPunchList.length,
            (index) {
              final data = gpsContr.gpsPunchList[index];
              return Column(
                children: [
                  const Divider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.h),
                    decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                        border:
                            Border.all(color: Colors.grey.withOpacity(0.7))),
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 40.h,
                              backgroundImage: data["Imagepath"] == null ||
                                      data["Imagepath"] == ""
                                  ?  AssetImage(assetsImage().userImageIcon)
                                  : NetworkImage(
                                      "${ApiConstants.baseImageUrl}${data["Imagepath"]}"),
                            ),
                            SizedBox(
                              width: 15.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 15.h,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 75.w,
                                      child: Text("Emp Code",
                                          style: GoogleFonts.roboto(
                                            fontSize: 11.sp,
                                            color:
                                                Colors.black.withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                    ),
                                    Text(
                                      ": ",
                                      overflow: TextOverflow.clip,
                                      style: GoogleFonts.roboto(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 120.w,
                                      child: Text(
                                        "${data["Empcode"]}",
                                        overflow: TextOverflow.clip,
                                        style: GoogleFonts.roboto(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 75.w,
                                      child: Text("Emp Name",
                                          style: GoogleFonts.roboto(
                                            fontSize: 11.sp,
                                            color:
                                                Colors.black.withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                    ),
                                    Text(
                                      ": ",
                                      overflow: TextOverflow.clip,
                                      style: GoogleFonts.roboto(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 120.w,
                                      child: Text(
                                        "${data["empname"]}",
                                        overflow: TextOverflow.clip,
                                        style: GoogleFonts.roboto(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: 100.w,
                              child: Text("Punching Time",
                                  style: GoogleFonts.roboto(
                                    fontSize: 11.sp,
                                    color: Colors.black.withOpacity(0.5),
                                    fontWeight: FontWeight.w600,
                                  )),
                            ),
                            Text(
                              ": ",
                              overflow: TextOverflow.clip,
                              style: GoogleFonts.roboto(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              child: SizedBox(
                                child: Text(
                                  "${data["Time1"]}",
                                  overflow: TextOverflow.clip,
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            SizedBox(
                              width: 100.w,
                              child: Text("Address",
                                  style: GoogleFonts.roboto(
                                    fontSize: 11.sp,
                                    color: Colors.black.withOpacity(0.5),
                                    fontWeight: FontWeight.w600,
                                  )),
                            ),
                            Text(
                              ": ",
                              overflow: TextOverflow.clip,
                              style: GoogleFonts.roboto(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              child: SizedBox(
                                child: Text(
                                  "${data["location"]}",
                                  overflow: TextOverflow.clip,
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        // SizedBox(width: 250.w, child: Text(data["location"])),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              // height: 30.h,
                              child: ElevatedButton(
                                  onPressed: () {
                                    gpsContr.add(AdminGpsPunchHandlePunchEvent(
                                        isApproved: true, id: data["id"]));
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green),
                                  child: Text(
                                    "Approve",
                                    style: GoogleFonts.roboto(
                                        color: Colors.white, fontSize: 10.sp),
                                  )),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Expanded(
                              // height: 30.h,
                              child: ElevatedButton(
                                  onPressed: () {
                                    gpsContr.add(AdminGpsPunchHandlePunchEvent(
                                        isApproved: false, id: data["id"]));
                                  },
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red),
                                  child: Text(
                                    "Reject",
                                    style: GoogleFonts.roboto(
                                        color: Colors.white, fontSize: 10.sp),
                                  )),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              );
            },
          ),
        );
      },
    );
  }
}
