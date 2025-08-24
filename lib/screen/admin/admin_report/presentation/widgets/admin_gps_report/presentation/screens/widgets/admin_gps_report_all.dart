import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/global/images.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_event.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/bloc/admin_gps_report_state.dart';
import 'package:biometrics/screen/admin/admin_report/presentation/widgets/admin_gps_report/presentation/screens/widgets/admin_gps_report_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../global/colors.dart';

class AdminGpsReportAll extends StatelessWidget {
  const AdminGpsReportAll({super.key});

  @override
  Widget build(BuildContext context) {
    final adminGpsContr = context.read<AdminGpsReportBloc>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Gps Report"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.h),
        child: Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                    onPressed: () {
                      adminGpsContr.add(AdminGpsReportDayDecrementEvent());
                    },
                    icon: const Icon(Icons.arrow_back_ios_new)),
                BlocBuilder<AdminGpsReportBloc, AdminGpsReportState>(
                  builder: (context, state) {
                    return Text(
                      adminGpsContr.selectedDate!,
                      style: GoogleFonts.roboto(
                          fontWeight: FontWeight.w500, fontSize: 14.h),
                    );
                  },
                ),
                IconButton(
                    onPressed: () {
                      adminGpsContr.add(AdminGpsReportDayIncrementEvent());
                    },
                    icon: const Icon(Icons.arrow_forward_ios_outlined)),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            SearchBar(
              leading: const Icon(Icons.search, color: Colors.grey),
              hintText: "Search Here",
              controller: adminGpsContr.searchController,
              onChanged: (value) {
                adminGpsContr.add((AdminGpsReportSearchEvent()));
              },
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              elevation: const WidgetStatePropertyAll(3),
              // halka shadow
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 16),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // round look
                  side:
                      const BorderSide(color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: const WidgetStatePropertyAll(Colors.black26),
              // soft shadow color
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            ),
            SizedBox(
              height: 10.h,
            ),
            Expanded(
              child: BlocConsumer<AdminGpsReportBloc, AdminGpsReportState>(
                listener: (context, state) {
                  if (state is GotAdminGpsReportErrorState) {
                    AppConstants.customSnackBar(
                        ctx: context, msg: state.msg, isSuccess: false);
                  }
                },
                builder: (context, state) {
                  if (state is LoadingAdminGpsReportState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  return adminGpsContr.reportList.isEmpty
                      ? const Center(
                          child: Text("No Data"),
                        )
                      : ListView.separated(
                          separatorBuilder: (context, index) => SizedBox(
                                height: 10.h,
                              ),
                          itemCount: adminGpsContr.reportList.length,
                          itemBuilder: (context, index) {
                            final data = adminGpsContr.reportList[index];
                            return Container(
                              margin: EdgeInsets.symmetric(horizontal: 10.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5.r),
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15.w, vertical: 10.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 30.r,
                                          backgroundImage: NetworkImage(
                                            "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                          ),
                                        ),
                                        SizedBox(width: 12.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              _buildInfoRow(
                                                  "Emp Code", data["Empcode"]),
                                              SizedBox(height: 5.h),
                                              _buildInfoRow(
                                                  "Emp Name", data["empname"]),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),
                                    _buildInfoRow("Location", data["location"]),
                                    SizedBox(height: 5.h),
                                    _buildInfoRow("Time", data["Time1"]),
                                    SizedBox(height: 12.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            adminGpsContr.add(
                                              AdminGpsReportCreateMapEvent(
                                                image:
                                                    "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                                empCode: data["Empcode"],
                                              ),
                                            );
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const AdminGpsReportMap(),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.green,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 16.w,
                                                vertical: 8.h),
                                          ),
                                          child: Text(
                                            "Draw Route",
                                            style: GoogleFonts.roboto(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ),
                                        Image.asset(
                                          assetsImage().gpsIcon,
                                          height: 60.h,
                                          fit: BoxFit.contain,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          });
                  // : SingleChildScrollView(
                  //     scrollDirection: Axis.horizontal,
                  //     child: Padding(
                  //       padding: EdgeInsets.all(8.h),
                  //       child: DataTable(
                  //           border: TableBorder.all(),
                  //           columns: [
                  //             DataColumn(
                  //                 label: Expanded(
                  //               child: Center(
                  //                 child: Text(
                  //                   "EMP Id",
                  //                   style: GoogleFonts.roboto(fontSize: 9.sp),
                  //                 ),
                  //               ),
                  //             )),
                  //             DataColumn(
                  //                 label: Expanded(
                  //               child: Center(
                  //                 child: Text(
                  //                   "EMP Name",
                  //                   style: GoogleFonts.roboto(fontSize: 9.sp),
                  //                 ),
                  //               ),
                  //             )),
                  //             DataColumn(
                  //                 label: Expanded(
                  //               child: Center(
                  //                   widthFactor: 1.4,
                  //                   child: Text(
                  //                     "Location",
                  //                     textAlign: TextAlign.center,
                  //                     style:
                  //                         GoogleFonts.roboto(fontSize: 9.sp),
                  //                   )),
                  //             )),
                  //             DataColumn(
                  //                 label: Expanded(
                  //               child: Center(
                  //                   child: Text(
                  //                 "Time",
                  //                 style: GoogleFonts.roboto(fontSize: 9.sp),
                  //               )),
                  //             )),
                  //           ],
                  //           rows: List.generate(
                  //             adminGpsContr.reportList.length,
                  //             (index) {
                  //               final data = adminGpsContr.reportList[index];
                  //               return DataRow(cells: [
                  //                 DataCell(ConstrainedBox(
                  //                     constraints:
                  //                         BoxConstraints(minWidth: 60.h),
                  //                     child:
                  //                         Center(child: Text(data.cardNo)))),
                  //                 DataCell(ConstrainedBox(
                  //                     constraints:
                  //                         BoxConstraints(minWidth: 60.h),
                  //                     child: Center(
                  //                         child: Text(data.employeeName)))),
                  //                 DataCell(ConstrainedBox(
                  //                     constraints:
                  //                         BoxConstraints(minWidth: 60.h),
                  //                     child: Center(
                  //                         child: Text(data.location)))),
                  //                 DataCell(ConstrainedBox(
                  //                     constraints:
                  //                         BoxConstraints(minWidth: 60.h),
                  //                     child: Center(child: Text(data.time)))),
                  //               ]);
                  //             },
                  //           )),
                  //     ),
                  //   );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80.w, // fixed छोटा width सिर्फ label के लिए
          child: Text(
            label,
            style: GoogleFonts.roboto(
              fontSize: 12.sp,
              color: Colors.black.withOpacity(0.5),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(": ",
            style: GoogleFonts.roboto(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            )),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.roboto(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
