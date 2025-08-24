import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/Manual_punch/presentation/bloc/admin_manual_punch_bloc.dart';
import 'package:biometrics/screen/admin/Manual_punch/presentation/screen/widgets/add_manual_punch/screen/admin_insert_manual_punch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../global/colors.dart';

class AdminManualPunch extends StatelessWidget {
  const AdminManualPunch({super.key});

  @override
  Widget build(BuildContext context) {
    final manualContr = BlocProvider.of<AdminManualPunchBloc>(context);
    manualContr.add(AdminManualPunchGetAllEmployeesEvent());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
          ctx: context, title: "Manual Punch", isToHome: true),
      body: Column(
        children: [
          SizedBox(
            height: 3.h,
          ),
          SearchBar(
            controller: manualContr.searchController,
            hintText: "Search Employee",
            leading: const Icon(Icons.search, color: Colors.grey),
            onChanged: (_) => manualContr.add(AdminManualPunchSearchEvent()),
            backgroundColor: WidgetStateProperty.all(Colors.white),
            elevation: WidgetStateProperty.all(4),
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 16),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: const BorderSide(color: appColors.primaryColor, width: 1),
              ),
            ),
            shadowColor: WidgetStateProperty.all(Colors.black26),
            overlayColor: WidgetStateProperty.all(Colors.transparent),
          ),
          SizedBox(
            height: 10.h,
          ),
          Expanded(
            child: BlocConsumer<AdminManualPunchBloc, AdminManualPunchState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is AdminManualPunchGettingAllEmployeesState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return manualContr.employeeList.isEmpty
                    ? const Center(
                        child: Text("No Data"),
                      )
                    : ListView.separated(
                        itemBuilder: (context, index) {
                          final data = manualContr.employeeList[index];
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top Row with Image + Emp Info
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 30.r,
                                      backgroundColor: Colors.grey.shade200,
                                      child: ClipOval(
                                        child: (data["Imagepath"] != null &&
                                            data["Imagepath"].toString().isNotEmpty)
                                            ? Image.network(
                                          "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                          width: 60.w,
                                          height: 60.w,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => Icon(
                                            Icons.person,
                                            size: 30.sp,
                                            color: Colors.grey,
                                          ),
                                        )
                                            : Icon(
                                          Icons.person,
                                          size: 30.sp,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          buildInfoRow("Emp Code", data["EmpCode"].toString()),
                                          buildInfoRow("Emp Name", data["EmpName"].toString()),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 12.h),

                                // Details Section
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    buildInfoRow("Department", data["Dept_Name"]),
                                    buildInfoRow("Designation", data["Desig_Name"]),
                                    buildInfoRow("Branch", data["Branch_Name"]),
                                    buildInfoRow("Company Name", data["CompanyName"]),
                                  ],
                                ),

                                SizedBox(height: 12.h),

                                // Button
                                Center(
                                  child: SizedBox(
                                    width: 0.7.sw,
                                    child: AppConstants.customSingleButtons(
                                      onPressed: () {
                                        manualContr.add(
                                          AdminManualPunchInsertPunchEvent(data: data),
                                        );
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => const AdminInsertManualPunch(),
                                          ),
                                        );
                                      },
                                      hint: "Add Manual Attendance",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                          // return Container(
                          //   margin: EdgeInsets.symmetric(horizontal: 20.h),
                          //   decoration: const BoxDecoration(
                          //       color: Colors.white,
                          //       border: Border(
                          //           bottom: BorderSide(color: Colors.grey),
                          //           top: BorderSide(color: Colors.grey),
                          //           right: BorderSide(color: Colors.grey),
                          //           left: BorderSide(color: Colors.grey)),
                          //       borderRadius:
                          //           BorderRadius.all(Radius.circular(10))),
                          //   child: Padding(
                          //     padding: EdgeInsets.symmetric(horizontal: 13.h),
                          //     child: Column(
                          //       children: [
                          //         Column(
                          //           crossAxisAlignment:
                          //               CrossAxisAlignment.start,
                          //           children: [
                          //             SizedBox(
                          //               height: 10.h,
                          //             ),
                          //             Row(
                          //               children: [
                          //                 CircleAvatar(
                          //                   radius: 28.h,
                          //                   backgroundImage: data[
                          //                                   "Imagepath"] ==
                          //                               null ||
                          //                           data["Imagepath"] == ""
                          //                       ? const AssetImage(
                          //                           "assets/user_image.png")
                          //                       : NetworkImage(
                          //                           "${ApiConstants.baseImageUrl}${data["Imagepath"]}"),
                          //                 ),
                          //                 SizedBox(
                          //                   width: 10.h,
                          //                 ),
                          //                 Column(
                          //                   crossAxisAlignment:
                          //                       CrossAxisAlignment.start,
                          //                   children: [
                          //                     Text(
                          //                       data["EmpName"],
                          //                       style: GoogleFonts.roboto(
                          //                         fontSize: 16.sp,
                          //                         color: Colors.black,
                          //                         fontWeight: FontWeight.w600,
                          //                       ),
                          //                     ),
                          //                     Text(
                          //                       data["Desig_Name"],
                          //                       style: GoogleFonts.roboto(
                          //                         fontSize: 9.5.sp,
                          //                         color: Colors.black
                          //                             .withOpacity(0.7),
                          //                         fontWeight: FontWeight.w500,
                          //                       ),
                          //                     )
                          //                   ],
                          //                 )
                          //               ],
                          //             ),
                          //             SizedBox(
                          //               height: 18.h,
                          //             ),
                          //             SingleChildScrollView(
                          //               scrollDirection: Axis.horizontal,
                          //               child: Column(
                          //                 crossAxisAlignment:
                          //                     CrossAxisAlignment.start,
                          //                 children: [
                          //                   Row(
                          //                     children: [
                          //                       Column(
                          //                         mainAxisAlignment:
                          //                             MainAxisAlignment.start,
                          //                         crossAxisAlignment:
                          //                             CrossAxisAlignment.start,
                          //                         children: [
                          //                           Row(
                          //                             children: [
                          //                               SizedBox(
                          //                                 width: 110.w,
                          //                                 child: Text(
                          //                                     "Employee Code ",
                          //                                     style: GoogleFonts
                          //                                         .roboto(
                          //                                       fontSize: 12.sp,
                          //                                       color: Colors
                          //                                           .black
                          //                                           .withOpacity(
                          //                                               0.5),
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                     )),
                          //                               ),
                          //                               SizedBox(
                          //                                 width: 80.w,
                          //                                 child: Text(
                          //                                     data["EmpCode"],
                          //                                     style: GoogleFonts
                          //                                         .roboto(
                          //                                       fontSize: 12.sp,
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                     )),
                          //                               ),
                          //                               SizedBox(width: 10.w),
                          //                               Row(
                          //                                 children: [
                          //                                   SizedBox(
                          //                                     width: 110.w,
                          //                                     child: Text(
                          //                                         "Branch",
                          //                                         style:
                          //                                             GoogleFonts
                          //                                                 .roboto(
                          //                                           fontSize:
                          //                                               12.sp,
                          //                                           color: Colors
                          //                                               .black
                          //                                               .withOpacity(
                          //                                                   0.5),
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .w600,
                          //                                         )),
                          //                                   ),
                          //                                   ConstrainedBox(
                          //                                     constraints:
                          //                                         BoxConstraints(
                          //                                             maxWidth:
                          //                                                 80.w),
                          //                                     child: Text(
                          //                                         data[
                          //                                             "Branch_Name"],
                          //                                         style:
                          //                                             GoogleFonts
                          //                                                 .roboto(
                          //                                           fontSize:
                          //                                               12.sp,
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .w600,
                          //                                         )),
                          //                                   ),
                          //                                 ],
                          //                               ),
                          //                             ],
                          //                           ),
                          //                           Row(
                          //                             children: [
                          //                               SizedBox(
                          //                                 width: 110.w,
                          //                                 child: Text(
                          //                                     "Card No.",
                          //                                     style: GoogleFonts
                          //                                         .roboto(
                          //                                       fontSize: 12.sp,
                          //                                       color: Colors
                          //                                           .black
                          //                                           .withOpacity(
                          //                                               0.5),
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                     )),
                          //                               ),
                          //                               SizedBox(
                          //                                 width: 80.w,
                          //                                 child: Text(
                          //                                     data["CardNo"],
                          //                                     style: GoogleFonts
                          //                                         .roboto(
                          //                                       fontSize: 12.sp,
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                     )),
                          //                               ),
                          //                               SizedBox(width: 10.w),
                          //                               Row(
                          //                                 children: [
                          //                                   SizedBox(
                          //                                     width: 110.w,
                          //                                     child: Text(
                          //                                         "shift",
                          //                                         style:
                          //                                             GoogleFonts
                          //                                                 .roboto(
                          //                                           fontSize:
                          //                                               12.sp,
                          //                                           color: Colors
                          //                                               .black
                          //                                               .withOpacity(
                          //                                                   0.5),
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .w600,
                          //                                         )),
                          //                                   ),
                          //                                   ConstrainedBox(
                          //                                     constraints:
                          //                                         BoxConstraints(
                          //                                             maxWidth:
                          //                                                 80.w),
                          //                                     child: Text(
                          //                                         data[
                          //                                             "shiftcode"],
                          //                                         style:
                          //                                             GoogleFonts
                          //                                                 .roboto(
                          //                                           fontSize:
                          //                                               12.sp,
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .w600,
                          //                                         )),
                          //                                   ),
                          //                                 ],
                          //                               ),
                          //                             ],
                          //                           ),
                          //                           Row(
                          //                             children: [
                          //                               SizedBox(
                          //                                 width: 110.w,
                          //                                 child: Text(
                          //                                     "Company Name ",
                          //                                     style: GoogleFonts
                          //                                         .roboto(
                          //                                       fontSize: 12.sp,
                          //                                       color: Colors
                          //                                           .black
                          //                                           .withOpacity(
                          //                                               0.5),
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                     )),
                          //                               ),
                          //                               SizedBox(
                          //                                 width: 80.w,
                          //                                 child: Text(
                          //                                     overflow:
                          //                                         TextOverflow
                          //                                             .clip,
                          //                                     "${data["CompanyName"]}",
                          //                                     style: GoogleFonts
                          //                                         .roboto(
                          //                                       fontSize: 12.sp,
                          //                                       fontWeight:
                          //                                           FontWeight
                          //                                               .w600,
                          //                                     )),
                          //                               ),
                          //                               SizedBox(width: 10.w),
                          //                               Row(
                          //                                 children: [
                          //                                   SizedBox(
                          //                                     width: 110.w,
                          //                                     child: Text(
                          //                                         "Office policy",
                          //                                         style:
                          //                                             GoogleFonts
                          //                                                 .roboto(
                          //                                           fontSize:
                          //                                               12.sp,
                          //                                           color: Colors
                          //                                               .black
                          //                                               .withOpacity(
                          //                                                   0.5),
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .w600,
                          //                                         )),
                          //                                   ),
                          //                                   ConstrainedBox(
                          //                                     constraints:
                          //                                         BoxConstraints(
                          //                                             maxWidth:
                          //                                                 80.w),
                          //                                     child: Text(
                          //                                         data["OfficeTimePolicyName"] ??
                          //                                             "",
                          //                                         style:
                          //                                             GoogleFonts
                          //                                                 .roboto(
                          //                                           fontSize:
                          //                                               12.sp,
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .w600,
                          //                                         )),
                          //                                   ),
                          //                                 ],
                          //                               ),
                          //                             ],
                          //                           )
                          //                         ],
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ],
                          //               ),
                          //             ),
                          //             SizedBox(
                          //               height: 10.h,
                          //             ),
                          //           ],
                          //         ),
                          //         Row(
                          //           mainAxisAlignment:
                          //               MainAxisAlignment.spaceAround,
                          //           children: [
                          //             Center(
                          //                 child:
                          //                     AppConstants.customSingleButtons(
                          //                         onPressed: () {
                          //                           manualContr.add(
                          //                               AdminManualPunchInsertPunchEvent(
                          //                                   data: data));
                          //                           Navigator.of(context)
                          //                               .push(MaterialPageRoute(
                          //                             builder: (context) =>
                          //                                 const AdminInsertManualPunch(),
                          //                           ));
                          //                         },
                          //                         hint:
                          //                             "Add Manual Attendance")),
                          //           ],
                          //         ),
                          //         SizedBox(
                          //           height: 10.h,
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // );
                        },
                        separatorBuilder: (context, index) => const SizedBox(
                              height: 20,
                            ),
                        itemCount: manualContr.employeeList.length);
              },
            ),
          ),
        ],
      ),
    );
  }
  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 0.28.sw, // fix label ka width responsive
            child: Text(
              "$label: ",
              style: GoogleFonts.roboto(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black.withOpacity(0.6),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.roboto(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
