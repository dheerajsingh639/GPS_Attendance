import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminGpsReportMapDetail extends StatelessWidget {
  const AdminGpsReportMapDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminGpsReportBloc>(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            spacing: 10,
            children: [
              // Container(
              //   height: 45.h,
              //   width: 110.w,
              //   decoration: BoxDecoration(
              //       color: appColors.primaryColor,
              //       borderRadius: BorderRadius.all(Radius.circular(5.r))),
              //   child: Center(
              //     child: BlocBuilder<AdminGpsReportBloc, AdminGpsReportState>(
              //       builder: (context, state) {
              //         return gpsContr.isPolylineCreated
              //             ? Text(
              //                 textScaleFactor: 1,
              //                 "Total Travel Time \n${gpsContr.employeeRoutes.isNotEmpty && gpsContr.employeeRoutes[0]["time"] != null ? gpsContr.timeDifference(gpsContr.employeeRoutes[0]["time"], gpsContr.employeeRoutes[gpsContr.employeeRoutes.length - 1]["time"]) : "0:0"} Hours",
              //                 textAlign: TextAlign.center,
              //                 style: GoogleFonts.roboto(
              //                     color: Colors.white,
              //                     fontSize: 10.sp,
              //                     fontWeight: FontWeight.w500),
              //               )
              //             : const CircularProgressIndicator(
              //                 color: Colors.white,
              //               );
              //       },
              //     ),
              //   ),
              // ),
              Expanded(
                child: Container(
                  height: 45.h,
                  width: 110.w,
                  decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.all(Radius.circular(5.r))),
                  child: Center(
                    child: BlocBuilder<AdminGpsReportBloc, AdminGpsReportState>(
                      builder: (context, state) {
                        return Text(
                          textScaleFactor: 1,
                          "Total Distance\n${gpsContr.isPolylineCreated && gpsContr.totalDistance != 0 ? (gpsContr.totalDistance) : "0"} km",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.roboto(
                              color: Colors.white, fontWeight: FontWeight.w500),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 45.h,
                  width: 110.w,
                  decoration: BoxDecoration(
                      color: appColors.primaryColor,
                      borderRadius: BorderRadius.all(Radius.circular(5.r))),
                  child: Center(
                    child: BlocBuilder<AdminGpsReportBloc, AdminGpsReportState>(
                      builder: (context, state) {
                        return gpsContr.isPolylineCreated
                            ? Text(
                                textScaleFactor: 1,
                                "Working Time \n${gpsContr.employeeRoutes.isNotEmpty && gpsContr.employeeRoutes[0]["time"] != null ? gpsContr.timeDifference(gpsContr.employeeRoutes[0]["time"], gpsContr.employeeRoutes[gpsContr.employeeRoutes.length - 1]["time"]) : "0:0"} Hours",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.roboto(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            : const CircularProgressIndicator(
                                color: Colors.white,
                              );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
          height: MediaQuery.of(context).size.height * .3,
          child: Row(
            children: [
              BlocBuilder<AdminGpsReportBloc, AdminGpsReportState>(
                builder: (context, state) {
                  return SizedBox(
                      width: MediaQuery.of(context).size.width / 2.5,
                      child: Center(
                        child: gpsContr.employeeRoutes.isNotEmpty
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 40.w,
                                        child: Text(
                                          "Name",
                                          textScaleFactor: 1,
                                          style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Text(
                                        ": ",
                                        style: GoogleFonts.roboto(
                                            color: Colors.grey,
                                            fontSize: 13.sp),
                                      ),
                                      Expanded(
                                        child: SizedBox(
                                          child: Text(
                                            "${gpsContr.employeeRoutes[0]["empname"]}",
                                            textScaleFactor: 1,
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 40.w,
                                        child: Text(
                                          "Code",
                                          textScaleFactor: 1,
                                          style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Text(
                                        ": ",
                                        style: GoogleFonts.roboto(
                                            color: Colors.grey,
                                            fontSize: 13.sp),
                                      ),
                                      Expanded(
                                        child: SizedBox(
                                          child: Text(
                                            "${gpsContr.employeeRoutes[0]["empcode"]}",
                                            textScaleFactor: 1,
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 40.w,
                                        child: Text(
                                          "Date",
                                          textScaleFactor: 1,
                                          style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Text(
                                        ": ",
                                        style: GoogleFonts.roboto(
                                            color: Colors.grey,
                                            fontSize: 13.sp),
                                      ),
                                      Expanded(
                                        child: SizedBox(
                                          child: Text(
                                            "${gpsContr.employeeRoutes[0]["Date1"]}",
                                            textScaleFactor: 1,
                                            style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            : const Center(child: Text("No Data")),
                      ));
                },
              ),
              Container(
                width: 2,
                color: Colors.black87,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: Text(
                        "Field Staff Tracking",
                        textAlign: TextAlign.center,
                        textScaleFactor: 1,
                        style: GoogleFonts.roboto(
                            fontSize: 15.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    BlocBuilder<AdminGpsReportBloc, AdminGpsReportState>(
                      builder: (context, state) {
                        if (state is AdminGpsReportCreateMapState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        return Expanded(
                          child: Container(
                            padding: EdgeInsets.only(left: 10.w),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.vertical,
                              child: Column(
                                  children: gpsContr.employeeRoutes.isNotEmpty
                                      ? List.generate(
                                          gpsContr.employeeRoutes.length,
                                          (index) => Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 3.h),
                                            child: IntrinsicHeight(
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
                                                    children: [
                                                      Text(
                                                        "● ",
                                                        style: GoogleFonts.roboto(
                                                            fontSize: 13.sp,
                                                            height: .9.sp,
                                                            color: appColors
                                                                .primaryColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    ],
                                                  ),
                                                  Expanded(
                                                    child: SizedBox(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            "Meeting at ${gpsContr.employeeRoutes[index]["time"]}",
                                                            textScaleFactor: 1,
                                                            style: GoogleFonts.roboto(
                                                                fontSize: 12.sp,
                                                                color: Colors
                                                                    .green,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                          Text(
                                                            "Location : ${gpsContr.employeeRoutes[index]["location"]}",
                                                            textScaleFactor: 1,
                                                            style: GoogleFonts
                                                                .roboto(
                                                                    fontSize:
                                                                        10.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 5.w,
                                                  ),
                                                  index ==
                                                          gpsContr.employeeRoutes
                                                                  .length -
                                                              1
                                                      ? const SizedBox()
                                                      : Column(
                                                          children: [
                                                            Container(
                                                              height: 10,
                                                              width: 5,
                                                              decoration: const BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Colors
                                                                      .green),
                                                            ),
                                                            Expanded(
                                                              child: Container(
                                                                  width: 2,
                                                                  color: Colors
                                                                      .green),
                                                            ),
                                                          ],
                                                        ),
                                                  index ==
                                                          gpsContr.employeeRoutes
                                                                  .length -
                                                              1
                                                      ? const SizedBox()
                                                      : SizedBox(
                                                          width: 5.w,
                                                        ),
                                                  index >
                                                          gpsContr.distance
                                                                  .length -
                                                              1
                                                      ? const SizedBox()
                                                      : Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              "Distance",
                                                              style: GoogleFonts.roboto(
                                                                  height: 1,
                                                                  fontSize:
                                                                      8.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                            Text(
                                                              "${gpsContr.distance[index] != 0 ? (gpsContr.distance[index] / 1000).toString().substring(0, (gpsContr.distance[index] / 1000).toString().length > 3 ? 4 : (gpsContr.distance[index] / 1000).toString().length) : "0"} KM",
                                                              textScaleFactor:
                                                                  1,
                                                              style: GoogleFonts.roboto(
                                                                  fontSize:
                                                                      8.sp,
                                                                  color: Colors
                                                                      .green,
                                                                  height: 1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                            Text(
                                                              "Duration",
                                                              style: GoogleFonts.roboto(
                                                                  fontSize:
                                                                      8.sp,
                                                                  height: 1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                            Text(
                                                              "${gpsContr.timeDifference(gpsContr.employeeRoutes[index]["time"], gpsContr.employeeRoutes[index + 1]["time"])} Hours",
                                                              textScaleFactor:
                                                                  1,
                                                              style: GoogleFonts.roboto(
                                                                  fontSize:
                                                                      8.sp,
                                                                  color: Colors
                                                                      .green,
                                                                  height: 1,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                          ],
                                                        )

                                                  // Text(
                                                  //   "● Meeting ${gpsContr.employeeRoutes[index]["time"]}",
                                                  //   style: GoogleFonts.roboto(
                                                  //       fontSize: 12.sp,
                                                  //       color: Colors.green,
                                                  //       fontWeight:
                                                  //           FontWeight.bold),
                                                  // ),
                                                  // Text(
                                                  //   "Location : ${gpsContr.employeeRoutes[index]["location"]}",
                                                  //   style: GoogleFonts.roboto(
                                                  //       fontSize: 10.sp,
                                                  //       fontWeight:
                                                  //           FontWeight.bold),
                                                  // ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        )
                                      : [
                                          const Center(
                                            child: Text("No Location Found"),
                                          )
                                        ]),
                            ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
