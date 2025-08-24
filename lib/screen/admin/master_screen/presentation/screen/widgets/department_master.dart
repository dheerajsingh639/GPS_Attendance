import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/department_master/department_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class DepartmentMasterScreen extends StatelessWidget {
  const DepartmentMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deptContr = BlocProvider.of<DepartmentMasterBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Department Master"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            TextField(
              controller: deptContr.deptNameController,
              decoration: InputDecoration(
                labelText: 'Department Name',
                labelStyle: const TextStyle(fontSize: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: deptContr.deptDescriptionController,
              maxLines: null,
              decoration: InputDecoration(
                labelText: 'Department Description',
                labelStyle: const TextStyle(fontSize: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      deptContr.add(DepartmentMasterResetEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(),
                      fixedSize: Size(120.w, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Reset',
                      style: TextStyle(color: Colors.black, fontSize: 12.sp),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      deptContr.isEdit
                          ? deptContr.add(DepartmentMasterUpdateClickedEvent())
                          : deptContr.add(DepartmentMasterSaveClickedEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryColor,
                      fixedSize: Size(120.w, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: BlocBuilder<DepartmentMasterBloc,
                        DepartmentMasterState>(
                      builder: (context, state) {
                        if (state is SavingDepartmentMasterState) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          );
                        }
                        return Text(
                          deptContr.isEdit ? "Update" : 'Save',
                          style:
                              TextStyle(color: Colors.white, fontSize: 12.sp),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            BlocConsumer<DepartmentMasterBloc, DepartmentMasterState>(
              listener: (context, state) {
                if (state is GotAllDepartmentMasterErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is DepartmentMasterSaveErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is DepartmentMasterSaveSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context,
                      msg: deptContr.isEdit ? "Update Success" : "Save Success",
                      isSuccess: true);
                } else if (state is DepartmentMasterDeleteSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                } else if (state is DepartmentMasterDeleteErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                }
              },
              builder: (context, state) {
                if (state is LoadingAllDepartmentMasterState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return deptContr.deptList.isEmpty
                    ? const Center(
                        child: Text("No Data"),
                      )
                    : ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(
                          height: 10.h,
                        ),
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: deptContr.deptList.length,
                        itemBuilder: (context, index) {
                          final data = deptContr.deptList[index];
                          return Container(
                            // margin: EdgeInsets.symmetric(horizontal: 0.h),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(10))),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 13.h),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 140.w,
                                            child: Text("Department Name ",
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
                                            width: 140.w,
                                            child: Text(
                                              "${data["Dept_Name"]}",
                                              softWrap: true,
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 140.w,
                                            child: Text(
                                                "DepartMent Description",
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
                                            width: 140.w,
                                            child: Text(
                                              data["Dept_Description"]
                                                  .toString(),
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        child: ElevatedButton(
                                            onPressed: () {
                                              deptContr.add(
                                                  DepartmentMasterDeleteClickedEvent(
                                                      id: data["DeptId"]));
                                            },
                                            style: ButtonStyle(
                                                backgroundColor:
                                                    const WidgetStatePropertyAll(
                                                        Colors.white),
                                                fixedSize:
                                                    WidgetStatePropertyAll(
                                                  Size(120.w, 40.h),
                                                ),
                                                shape: WidgetStatePropertyAll(
                                                    RoundedRectangleBorder(
                                                        side:
                                                            const BorderSide(),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    10)))),
                                            child: Text(
                                              'Remove',
                                              style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black),
                                            )),
                                      ),
                                      SizedBox(
                                        width: 10.h,
                                      ),
                                      Expanded(
                                        child: ElevatedButton(
                                            onPressed: () {
                                              deptContr.add(
                                                  DepartmentMasterEditClickedEvent(
                                                      data: data));
                                            },
                                            style: ButtonStyle(
                                                fixedSize:
                                                    WidgetStatePropertyAll(
                                                  Size(120.w, 40.h),
                                                ),
                                                backgroundColor:
                                                    const WidgetStatePropertyAll(
                                                  appColors.primaryColor,
                                                ),
                                                shape: WidgetStatePropertyAll(
                                                    RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    10)))),
                                            child: Text(
                                              'Edit',
                                              style: GoogleFonts.roboto(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.white),
                                            )),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                ],
                              ),
                            ),
                          );

                          // return ExpansionTile(
                          //   shape: const Border(),
                          //   title: Text(
                          //     data["Dept_Name"],
                          //     style: const TextStyle(
                          //       color:
                          //           //  _selectedIndex == index
                          //           //     ? Colors.white
                          //           //     :
                          //           Colors.black,
                          //       fontSize: 16,
                          //     ),
                          //   ),
                          //   // backgroundColor: _selectedIndex == index
                          //   //     ? Colors.orange
                          //   //     : Colors.grey.shade300,

                          //   children: [
                          //     Padding(
                          //       padding: EdgeInsets.symmetric(horizontal: 18.w),
                          //       child: Row(
                          //         mainAxisAlignment:
                          //             MainAxisAlignment.spaceBetween,
                          //         children: [
                          //           Text(data["Dept_Description"] != null ||
                          //                   data["Dept_Description"]
                          //                       .toString()
                          //                       .isEmpty
                          //               ? data["Dept_Description"]
                          //               : "No Data"),
                          //           Row(
                          //             children: [
                          //               IconButton(
                          //                   onPressed: () {
                          //                     deptContr.add(
                          //                         DepartmentMasterEditClickedEvent(
                          //                             data: data));
                          //                   },
                          //                   icon: const Icon(Icons.edit)),
                          //               IconButton(
                          //                   onPressed: () {
                          //                     deptContr.add(
                          //                         DepartmentMasterDeleteClickedEvent(
                          //                             id: data["DeptId"]));
                          //                   },
                          //                   icon: const Icon(
                          //                     Icons.delete,
                          //                     color: Colors.red,
                          //                   )),
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     )
                          //   ],
                          // );
                        },
                      );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
