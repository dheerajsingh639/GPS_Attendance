import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/screens/widgets/admin_gps_report_map.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_bloc.dart';
import 'package:biometrics/screen/employee/presentation/screen/homeScreen/presentation/bloc/home_screen_bloc/home_screen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../../../../../../global/images.dart';

class EmployeeGpsSubmitReport extends StatelessWidget {
  const EmployeeGpsSubmitReport({super.key});

  @override
  Widget build(BuildContext context) {
    final homeContr = BlocProvider.of<HomeScreenBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Gps Report',
            style: TextStyle(fontSize: 20, color: Colors.black)),
        elevation: 0,
      ),
      body: ListView(
        children: [
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                DateFormat('dd-MMMM-yyyy')
                    .format(homeContr.tempEmployeeSelectedGpsDate!)
                    .toString(),
                style: GoogleFonts.roboto(
                    color: appColors.primaryColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp),
              )
            ],
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
              builder: (context, state) {
                return homeContr.employeeGpsReport.isNotEmpty
                    ? ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(
                              height: 10.h,
                            ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: homeContr.employeeGpsReport.length,
                        itemBuilder: (context, index) {
                          final data = homeContr.employeeGpsReport[index];

                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 10.h),
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(05)),
                                border: Border.all(color: Colors.grey)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 15.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Row(
                                    children: [
                                      // CircleAvatar(
                                      //   radius: 30.r,
                                      //   backgroundImage: NetworkImage(
                                      //       "${ApiConstants.baseImageUrl}${data["Imagepath"]}"),
                                      // ),
                                      // SizedBox(
                                      //   width: 20.w,
                                      // ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 70.w,
                                                child: Text("Emp Code",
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
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: 145.w,
                                                child: Text(data.empCode,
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
                                                width: 70.w,
                                                child: Text("Emp Name",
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
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: 145.w,
                                                child: Text(
                                                    "${data.employeeName}",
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
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 70.w,
                                        child: Text("Location",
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
                                        width: 195.w,
                                        child: Text("${data.location}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ),
                                    ],
                                  ),
                                  Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 70.w,
                                          child: Text("Time",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        Text(": ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                        Text("${data.time}",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ]),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ElevatedButton(
                                          onPressed: () {
                                            BlocProvider.of<AdminGpsReportBloc>(
                                                    context)
                                                .add(AdminGpsReportCreateMapEvent(
                                                    image: "",
                                                    date:
                                                        "${homeContr.tempEmployeeSelectedGpsDate?.year}-${homeContr.tempEmployeeSelectedGpsDate?.month}-${homeContr.tempEmployeeSelectedGpsDate?.day}",
                                                    empCode: data.empCode));
                                            Navigator.of(context)
                                                .push(MaterialPageRoute(
                                              builder: (context) =>
                                                  const AdminGpsReportMap(),
                                            ));
                                          },
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.green),
                                          child: Text("Draw Route",
                                              style: GoogleFonts.roboto(
                                                // fontSize: 12.sp,
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                              ))),
                                      Image.asset(
                                        assetsImage().gpsIcon,
                                        height: 70.h,
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                ],
                              ),
                            ),
                          );
                        })
                    : const Center(child: Text("No Data"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
