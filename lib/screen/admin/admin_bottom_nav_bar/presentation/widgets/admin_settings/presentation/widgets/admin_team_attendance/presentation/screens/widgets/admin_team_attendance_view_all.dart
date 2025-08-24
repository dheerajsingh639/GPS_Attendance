import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/bloc/admin_team_attendance_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_settings/presentation/widgets/admin_team_attendance/presentation/screens/widgets/admin_team_attendance_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminTeamAttendanceViewAll extends StatelessWidget {
  const AdminTeamAttendanceViewAll({super.key});

  @override
  Widget build(BuildContext context) {
    final teamAtteContr = BlocProvider.of<AdminTeamAttendanceBloc>(context);
    return BlocBuilder<AdminTeamAttendanceBloc, AdminTeamAttendanceState>(
      builder: (context, state) {
        if (state is AdminTeamAttendanceGettingAllEmployeeState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        return teamAtteContr.employeeList.isEmpty
            ? const Center(
                child: Text("No Data"),
              )
            : Expanded(
                child: ListView(
                  children: List.generate(
                    teamAtteContr.employeeList.length,
                    (index) {
                      final data = teamAtteContr.employeeList[index];
                      return GestureDetector(
                          onTap: () => showDialog(
                                context: context,
                                builder: (context) {
                                  return AdminTeamAttendanceAlertDialog(
                                    empCode: data["EmpCode"],
                                  );
                                },
                              ),
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 15.h, vertical: 10.h),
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
                              padding: EdgeInsets.symmetric(horizontal: 13.h),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 35.h,
                                        backgroundColor: Colors.grey.shade200,
                                        child: ClipOval(
                                          child: (data["Imagepath"] != null &&
                                              data["Imagepath"].toString().isNotEmpty)
                                              ? Image.network(
                                            "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                            width: 70,  // 2 * radius
                                            height: 70,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              // Agar image load fail hoti hai toh icon dikhaye
                                              return const Icon(
                                                Icons.person,
                                                size: 40,
                                                color: Colors.grey,
                                              );
                                            },
                                          )
                                              : const Icon(
                                            Icons.person,
                                            size: 40,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10.h,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 80.w,
                                                child: Text("Emp Name",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      color: Colors.black
                                                          .withOpacity(0.5),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                              ),
                                              Text(
                                                " ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 14.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              SizedBox(
                                                width: .36.sw,
                                                child: Text(
                                                  "${data["EmpName"]}",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 80.w,
                                                child: Text("Emp Code",
                                                    style: GoogleFonts.roboto(
                                                      fontSize: 12.sp,
                                                      color: Colors.black
                                                          .withOpacity(0.5),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    )),
                                              ),
                                              Text(
                                                " ",
                                                style: GoogleFonts.roboto(
                                                  fontSize: 14.sp,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              SizedBox(
                                                width: .36.sw,
                                                child: Text(
                                                  "${data["EmpCode"]}",
                                                  style: GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 18.h,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 95.w,
                                                child: Text("Biometrics ID",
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
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: .52.sw,
                                                child: Text(data["CardNo"],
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
                                                width: 95.w,
                                                child: Text("Company Name ",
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
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: .52.sw,
                                                child: Text(data["CompanyName"],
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
                                                width: 95.w,
                                                child: Text("Branch",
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
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: .52.sw,
                                                child: Text(data["Branch_Name"],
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
                                                width: 95.w,
                                                child: Text("Department",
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
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: .52.sw,
                                                child: Text(data["Dept_Name"],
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
                                                width: 95.w,
                                                child: Text("Designation",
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
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: .52.sw,
                                                child: Text(data["Desig_Name"],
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
                                                width: 95.w,
                                                child: Text("Shift",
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
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                              SizedBox(
                                                width: .52.sw,
                                                child: Text(data["shiftcode"],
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
                                  // const Divider(),
                                ],
                              ),
                            ),
                          )
                          //  Container(
                          //     width: double.infinity,
                          //     padding: EdgeInsets.symmetric(
                          //         horizontal: 10.w, vertical: 10.h),
                          //     child: Row(
                          //       children: [
                          //         Column(
                          //           children: [
                          //             CircleAvatar(
                          //                 radius: 30.h,
                          //                 backgroundImage: data["Imagepath"] ==
                          //                             null ||
                          //                         data["Imagepath"] == ""
                          //                     ? const AssetImage(
                          //                         "assets/user_image.png")
                          //                     : NetworkImage(
                          //                         "${ApiConstants.baseImageUrl}${data["Imagepath"]}"))
                          //           ],
                          //         ),
                          //         SizedBox(
                          //           width: 10.w,
                          //         ),
                          //         Column(
                          //           crossAxisAlignment: CrossAxisAlignment.start,
                          //           children: [
                          //             Text(
                          //               data["EmpName"],
                          //               style: GoogleFonts.roboto(
                          //                   fontSize: 15.sp,
                          //                   fontWeight: FontWeight.w500),
                          //             ),
                          //             Text(
                          //               data["CompanyName"],
                          //               style: GoogleFonts.roboto(
                          //                 fontSize: 13.sp,
                          //               ),
                          //             ),
                          //             Text(
                          //               data["Dept_Name"],
                          //               style: GoogleFonts.roboto(
                          //                 fontSize: 13.sp,
                          //               ),
                          //             ),
                          //             Text(
                          //               data["Desig_Name"],
                          //               style: GoogleFonts.roboto(
                          //                 fontSize: 13.sp,
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          //       ],
                          //     )),
                          );
                    },
                  ),
                ),
              );
      },
    );
  }
}
