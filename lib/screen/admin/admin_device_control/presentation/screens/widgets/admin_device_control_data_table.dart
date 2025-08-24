import 'package:biometrics/global/colors.dart';
import 'package:biometrics/screen/admin/admin_device_control/presentation/bloc/admin_device_control_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDeviceControlDataTable extends StatelessWidget {
  const AdminDeviceControlDataTable({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceContr = BlocProvider.of<AdminDeviceControlBloc>(context);

    return BlocBuilder<AdminDeviceControlBloc, AdminDeviceControlState>(
      builder: (context, state) {
        if (state is AdminDeviceControlGettingMenuItemState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        return Padding(
          padding: EdgeInsets.only(right: 13.h, left: 11.h),
          child: deviceContr.dbUserList == null
              ? Center(
                  child: Text(
                  deviceContr.dbStatus,
                  style: GoogleFonts.roboto(
                      fontSize: 15.sp,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold),
                ))
              : deviceContr.dbUserList!.isEmpty
                  ? Center(
                      child: Text(
                        "No Data",
                        style: GoogleFonts.roboto(
                            fontSize: 15.sp,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                  : DataTable(
                      onSelectAll: (value) {
                        deviceContr.add(
                            AdminDeviceControlCheckBoxClickedEvent(index: -1));
                      },
                      border: TableBorder.all(),
                      headingRowColor:
                          const WidgetStatePropertyAll(appColors.primaryColor),
                      columns: [
                        DataColumn(
                          // headingRowAlignment: MainAxisAlignment.center,
                          label: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                BlocBuilder<AdminDeviceControlBloc,
                                    AdminDeviceControlState>(
                                  builder: (context, state) {
                                    return SizedBox(
                                      width: 20.w,
                                      child: Checkbox(
                                        side: WidgetStateBorderSide.resolveWith(
                                          (states) => const BorderSide(
                                              color: Colors.white),
                                        ),
                                        checkColor: Colors.white,
                                        activeColor: Colors.transparent,
                                        value: deviceContr.isAllUserSelected,
                                        onChanged: (value) => deviceContr.add(
                                            AdminDeviceControlCheckBoxClickedEvent(
                                                index: -1)),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "Select All",
                                  style: GoogleFonts.roboto(
                                      color: Colors.white, fontSize: 10.sp),
                                ),
                              ],
                            ),
                          ),
                        ),
                        DataColumn(
                          headingRowAlignment: MainAxisAlignment.center,
                          label: Text(
                            "User Id",
                            style: GoogleFonts.roboto(color: Colors.white),
                          ),
                        ),
                        DataColumn(
                          headingRowAlignment: MainAxisAlignment.center,
                          label: Text(
                            "User Type",
                            style: GoogleFonts.roboto(color: Colors.white),
                          ),
                        ),
                      ],
                      rows: List.generate(
                        deviceContr.dbUserList!.length,
                        (index) {
                          final data = deviceContr.dbUserList![index];
                          return DataRow(cells: [
                            DataCell(Center(
                              child: SizedBox(
                                child: Checkbox(
                                  side: WidgetStateBorderSide.resolveWith(
                                    (states) =>
                                        const BorderSide(color: Colors.black),
                                  ),
                                  checkColor: Colors.black,
                                  activeColor: Colors.transparent,
                                  onChanged: (value) {
                                    deviceContr.add(
                                        AdminDeviceControlCheckBoxClickedEvent(
                                            index: index));
                                  },
                                  value: deviceContr.selectedUserList
                                      .contains(index),
                                ),
                              ),
                            )),
                            DataCell(
                              SizedBox(
                                  width: 60.w,
                                  child: Center(
                                      child: Text("${data["user_id"]}"))),
                            ),
                            DataCell(
                              SizedBox(
                                  width: 60.w,
                                  child: Center(
                                      child: Text("${data["user_type"]}"))),
                            ),
                          ]);
                        },
                      )),
        );
      },
    );
  }
}
