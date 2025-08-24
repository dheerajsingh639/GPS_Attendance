import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/gps_tracker/presentation/bloc/admin_gps_tracker_bloc.dart';
import 'package:biometrics/screen/admin/gps_tracker/presentation/screens/widgets/custom_text_gps_tracker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../global/colors.dart';
import '../../../../../global/images.dart';

class GpsTracker extends StatelessWidget {
  const GpsTracker({super.key});

  @override
  Widget build(BuildContext context) {
    final gpsContr = BlocProvider.of<AdminGpsTrackerBloc>(context);
    gpsContr.add(AdminGpsTrackerGetAllEvent());
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppConstants.customAppBar(
            ctx: context, title: "GPS Tracking List", isToHome: true),
        body: Column(
          children: [
            SizedBox(
              height: 3.h,
            ),
            SearchBar(
              controller: gpsContr.searchController,
              hintText: "Search here",
              leading: const Icon(Icons.search, color: Colors.grey),
              onChanged: (_) => gpsContr.add(AdminGpsTrackerSearchEvent()),
              backgroundColor: WidgetStateProperty.all(Colors.white),
              elevation: WidgetStateProperty.all(4),
              padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 16),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side:
                      const BorderSide(color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: WidgetStateProperty.all(Colors.black26),
              overlayColor: WidgetStateProperty.all(Colors.transparent),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: BlocConsumer<AdminGpsTrackerBloc, AdminGpsTrackerState>(
                  listener: (context, state) {
                    if (state is AdminGpsTrackerGotErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    }
                  },
                  builder: (context, state) {
                    if (state is AdminGpsTrackerGettingState) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    return gpsContr.gpsList.isEmpty
                        ? const Center(
                            child: Text("No data"),
                          )
                        : ListView.separated(
                            separatorBuilder: (context, index) => SizedBox(
                              height: 10.h,
                            ),
                            itemBuilder: (context, index) {
                              final data = gpsContr.gpsList[index];
                              return GestureDetector(
                                onTap: () {
                                  // if (data["GpsActive"] == 1) {
                                  //   gpsContr.add(AdminGpsTrackerUpdateGpsTrackerEvent(
                                  //       data: data,
                                  //       index: gpsContr.gpsTimeList.length));
                                  // } else {
                                  // showDialog(
                                  //   context: context,
                                  //   builder: (context) => AlertDialog(
                                  //       actions: data["GpsActive"] == 1
                                  //           ? [
                                  //               TextButton(
                                  //                   onPressed: () {
                                  //                     Navigator.of(context)
                                  //                         .pop();
                                  //                   },
                                  //                   child: const Text("No")),
                                  //               TextButton(
                                  //                   onPressed: () {
                                  //                     gpsContr.add(
                                  //                         AdminGpsTrackerUpdateGpsTrackerEvent(
                                  //                             data: data,
                                  //                             index: gpsContr
                                  //                                 .gpsTimeList
                                  //                                 .length));
                                  //                     Navigator.of(context)
                                  //                         .pop();
                                  //                   },
                                  //                   child: const Text("Yes")),
                                  //             ]
                                  //           : [],
                                  //       content: data["GpsActive"] == 1
                                  //           ? const Text(
                                  //               "Would you like to stop tracking?")
                                  //           : gpsContr.customAlertDialog(
                                  //               data, context)),
                                  // );
                                  // }
                                },
                                child: Container(
                                  margin:
                                      EdgeInsets.symmetric(horizontal: 10.w),
                                  padding: EdgeInsets.symmetric(vertical: 10.h),
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black38),
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    spacing: 10.w,
                                    children: [
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Column(
                                        children: [
                                          CircleAvatar(
                                            radius: 25.r,
                                            backgroundColor: Colors.grey.shade200,
                                            child: Stack(
                                              children: [
                                                // Profile Image or Icon
                                                Positioned.fill(
                                                  child: ClipOval(
                                                    child: data["Imagepath"] != null &&
                                                        data["Imagepath"].toString().isNotEmpty
                                                        ? Image.network(
                                                      "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                                      fit: BoxFit.cover,
                                                      errorBuilder: (context, error, stackTrace) {
                                                        return Icon(Icons.person,
                                                            size: 28.r, color: Colors.grey);
                                                      },
                                                    )
                                                        : Icon(Icons.person, size: 28.r, color: Colors.grey),
                                                  ),
                                                ),

                                                // GPS Status Indicator (same position for both cases)
                                                Positioned(
                                                  bottom: 0,
                                                  right: 0,
                                                  child: Container(
                                                    width: 15.r,
                                                    height: 15.r,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: data["GpsActive"] == 1 ? Colors.green : Colors.red,
                                                      border: Border.all(color: Colors.white, width: 2),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
,                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Text(
                                            "Emp Code",
                                            style: GoogleFonts.roboto(
                                                color: Colors.grey,
                                                fontSize: 10.sp,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            width: 50.w,
                                            child: Text(
                                              "${data["Empcode"]}",
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.roboto(
                                                  color: Colors.black,
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          children: [
                                            CustomTextGpsTracker.customText(
                                              title: "Name",
                                              width: 78,
                                              value: "${data["EmpName"]}",
                                            ),
                                            CustomTextGpsTracker.customText(
                                              title: "Dept",
                                              width: 78,
                                              value: "${data["dept_Names"]}",
                                            ),
                                            CustomTextGpsTracker.customText(
                                              title: "Designation",
                                              width: 78,
                                              value: "${data["desig_Names"]}",
                                            ),
                                            CustomTextGpsTracker.customText(
                                              title: "Branch",
                                              width: 78,
                                              value: "${data["Branch_Names"]}",
                                            ),
                                            CustomTextGpsTracker.customText(
                                              title: "Company",
                                              width: 78,
                                              value: "${data["CompanyNames"]} ",
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                          ],
                                        ),
                                      ),
                                      // IconButton(
                                      //   onPressed: () {
                                      //     showDialog(
                                      //       context: context,
                                      //       builder: (context) => AlertDialog(
                                      //         content: data["GpsActive"] == 1
                                      //             ? gpsContr.customAlertDialog(data, context)
                                      //             : const Text("Please enable Tracing First"),
                                      //       ),
                                      //     );
                                      //   },
                                      //   icon: const Icon(Icons.edit),
                                      // )
                                      IconButton(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              content: data["GpsActive"] == 1
                                                  ? const Text(
                                                      "Would you like to stop tracking?")
                                                  : gpsContr.customAlertDialog(
                                                      data, context),
                                              actions: data["GpsActive"] == 1
                                                  ? [
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.of(context)
                                                              .pop();
                                                        },
                                                        child: const Text("No"),
                                                      ),
                                                      TextButton(
                                                        onPressed: () {
                                                          gpsContr.add(
                                                            AdminGpsTrackerUpdateGpsTrackerEvent(
                                                              data: data,
                                                              index: gpsContr
                                                                  .gpsTimeList
                                                                  .length,
                                                            ),
                                                          );
                                                          Navigator.of(context)
                                                              .pop();
                                                        },
                                                        child:
                                                            const Text("Yes"),
                                                      ),
                                                    ]
                                                  : [],
                                            ),
                                          );
                                        },
                                        icon: Image.asset(
                                          assetsImage().editButton,
                                          width: 30,
                                          height: 30,
                                          color: appColors.primaryColor,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                            itemCount: gpsContr.gpsList.length,
                          );
                  },
                ),
              ),
            ),
          ],
        ));
  }
}
