import 'package:biometrics/global/base_url.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/bloc/admin_access_control_report_bloc.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_access_control_report/presentation/screen/widgets/admin_assign_validity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../../../../../../global/colors.dart';

class AdminAccessControlReport extends StatelessWidget {
  const AdminAccessControlReport({super.key});

  @override
  Widget build(BuildContext context) {
    final accessContr = BlocProvider.of<AdminAccessControlReportBloc>(context);
    accessContr.add(AdminAccessControlReportGetAllEmployeesEvent());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
        ctx: context,
        title: "Manage user date validity",
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            child: SearchBar(
              controller: accessContr.searchController,
              hintText: "Search here",
              leading: const Icon(Icons.search, color: Colors.grey),
              onChanged: (value) {
                accessContr.add(AdminAccessControlReportSearchEvent());
              },
              backgroundColor: const WidgetStatePropertyAll(Colors.white),
              elevation: const WidgetStatePropertyAll(4),
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: const BorderSide(color: appColors.primaryColor, width: 1),
                ),
              ),
              shadowColor: const WidgetStatePropertyAll(Colors.black26),
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                BlocConsumer<AdminAccessControlReportBloc, AdminAccessControlReportState>(
                  listener: (context, state) {
                    if (state is AdminAccessControlReportGotEmployeeErrorState) {
                      AppConstants.customSnackBar(
                          ctx: context, msg: state.msg, isSuccess: false);
                    }
                  },
                  builder: (context, state) {
                    return state is AdminAccessControlReportGettingAllEmployeesState
                        ? const Center(child: CircularProgressIndicator())
                        : Column(
                      children: accessContr.employeeList.isEmpty
                          ? [
                        SizedBox(
                          height: 10.h,
                        ),
                        const Center(
                          child: Text("No data"),
                        )
                      ]
                          : List.generate(
                        accessContr.employeeList.length,
                            (index) {
                          final data = accessContr.employeeList[index];
                          return Container(
                            margin: EdgeInsets.all(10.h),
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.grey.withOpacity(0.5))),
                            width: double.infinity,
                            child: Padding(
                              padding: EdgeInsets.all(15.h),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 30.h,
                                        backgroundColor: Colors.grey.shade200,
                                        child: ClipOval(
                                          child: (data["Imagepath"] != null &&
                                              data["Imagepath"].toString().isNotEmpty)
                                              ? Image.network(
                                            "${ApiConstants.baseImageUrl}${data["Imagepath"]}",
                                            width: 60,  // 2 * radius
                                            height: 60,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              // Agar image load fail hoti hai toh fallback icon
                                              return const Icon(
                                                Icons.person,
                                                size: 30,
                                                color: Colors.grey,
                                              );
                                            },
                                          )
                                              : const Icon(
                                            Icons.person,
                                            size: 30,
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
                                                    style: GoogleFonts
                                                        .roboto(
                                                      fontSize: 12.sp,
                                                      color: Colors.black
                                                          .withOpacity(
                                                          0.5),
                                                      fontWeight:
                                                      FontWeight.w600,
                                                    )),
                                              ),
                                              SizedBox(
                                                width: .43.sw,
                                                child: Text(
                                                  data["EmpName"],
                                                  style:
                                                  GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    color: Colors.black,
                                                    fontWeight:
                                                    FontWeight.w600,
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
                                                    style: GoogleFonts
                                                        .roboto(
                                                      fontSize: 12.sp,
                                                      color: Colors.black
                                                          .withOpacity(
                                                          0.5),
                                                      fontWeight:
                                                      FontWeight.w600,
                                                    )),
                                              ),
                                              SizedBox(
                                                width: .43.sw,
                                                child: Text(
                                                  data["EmpCode"],
                                                  style:
                                                  GoogleFonts.roboto(
                                                    fontSize: 14.sp,
                                                    color: Colors.black,
                                                    fontWeight:
                                                    FontWeight.w600,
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
                                    children: [
                                      SizedBox(
                                        width: 110.w,
                                        child: Text("Biometrics ID",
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
                                            color: Colors.black
                                                .withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                      SizedBox(
                                        width: .5.sw,
                                        child: Text(data["CardNo"],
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
                                        width: 110.w,
                                        child: Text("Company Name ",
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
                                            color: Colors.black
                                                .withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                      SizedBox(
                                        width: .5.sw,
                                        child: Text(data["CompanyName"],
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
                                        width: 110.w,
                                        child: Text("Branch",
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
                                            color: Colors.black
                                                .withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                      SizedBox(
                                        width: .5.sw,
                                        child: Text(data["Branch_Name"],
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
                                        width: 110.w,
                                        child: Text("Department",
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
                                            color: Colors.black
                                                .withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                      SizedBox(
                                        width: .5.sw,
                                        child: Text(data["Dept_Name"],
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
                                        width: 110.w,
                                        child: Text("Designation",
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
                                            color: Colors.black
                                                .withOpacity(0.5),
                                            fontWeight: FontWeight.w600,
                                          )),
                                      SizedBox(
                                        width: .5.sw,
                                        child: Text(data["Desig_Name"],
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
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: 110.w,
                                            child: Text(
                                              "Validity Start",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight:
                                                FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 110.w,
                                            child: Text(
                                              "Validity End",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight:
                                                FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            ": ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              color: Colors.black
                                                  .withOpacity(0.5),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            ": ",
                                            style: GoogleFonts.roboto(
                                              fontSize: 12.sp,
                                              color: Colors.black
                                                  .withOpacity(0.5),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text('${data["Validitystart"]}',
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight:
                                                FontWeight.w600,
                                              )),
                                          Text("${data["validityENd"]}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight:
                                                FontWeight.w600,
                                              )),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  AppConstants.customSingleButtons(
                                      hint: "Edit",
                                      width: 330.w,
                                      onPressed: () {
                                        accessContr.add(
                                            AdminAccessControlReportEditClickedEvent(
                                                employee: data));
                                        Navigator.of(context)
                                            .push(MaterialPageRoute(
                                          builder: (context) =>
                                          const AdminAssignValidity(),
                                        ));
                                      }),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
