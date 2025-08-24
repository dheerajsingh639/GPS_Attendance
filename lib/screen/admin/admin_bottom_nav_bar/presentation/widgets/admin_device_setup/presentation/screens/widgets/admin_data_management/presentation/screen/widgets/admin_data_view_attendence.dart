import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/admin_bottom_nav_bar/presentation/widgets/admin_device_setup/presentation/screens/widgets/admin_data_management/presentation/bloc/admin_data_management_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDataViewAttendence extends StatelessWidget {
  const AdminDataViewAttendence({super.key});

  @override
  Widget build(BuildContext context) {
    final dataContr = BlocProvider.of<AdminDataManagementBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(ctx: context, title: "Attendance Log"),
      body: BlocBuilder<AdminDataManagementBloc, AdminDataManagementState>(
        builder: (context, state) {
          return dataContr.downloadDataList.isEmpty
              ? Center(
                  child: Text("No Data",
                      style: GoogleFonts.roboto(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      )),
                )
              : Padding(
                  padding: EdgeInsets.all(10.0.h),
                  child: ListView.separated(
                      itemBuilder: (context, index) {
                        final data = dataContr.downloadDataList[index];
                        return Container(
                          height: 50.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(color: Colors.grey)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text("Card No ",
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    color: Colors.black.withOpacity( 0.5),
                                    fontWeight: FontWeight.w600,
                                  )),
                              Text(data["CardNo"],
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  )),
                              Text("Log Time ",
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    color: Colors.black.withOpacity(.5),
                                    fontWeight: FontWeight.w600,
                                  )),
                              Text(data["Log_Date_time"],
                                  style: GoogleFonts.roboto(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ))
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(
                            height: 10.h,
                          ),
                      itemCount: dataContr.downloadDataList.length),
                );
        },
      ),
    );
  }
}
