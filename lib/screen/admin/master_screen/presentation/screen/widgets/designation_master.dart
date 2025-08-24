import 'package:biometrics/global/colors.dart';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/designation%20_master/designation_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class DesignationMasterScreen extends StatelessWidget {
  const DesignationMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final designContr = BlocProvider.of<DesignationMasterBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
          AppConstants.customAppBar(ctx: context, title: "Designation Master"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10.h,
          ),
          AppConstants.customTextField(
            hint: "Designation",
            controller: designContr.designationController,
          ),
          BlocBuilder<DesignationMasterBloc, DesignationMasterState>(
            builder: (context, state) {
              return designContr.isEdit
                  ? Column(
                      children: [
                        SizedBox(height: 15.h),
                        AppConstants.customTextField(
                            hint: "Description",
                            controller:
                                designContr.designationDescriptionController),
                      ],
                    )
                  : const SizedBox();
            },
          ),
          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      designContr.add(DesignationMasterClearVariableEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Colors.grey),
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
                      designContr.add(DesignationMasterSaveClickedEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColors.primaryColor,
                      fixedSize: Size(120.w, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: BlocBuilder<DesignationMasterBloc,
                        DesignationMasterState>(
                      builder: (context, state) {
                        if (state is DesignationMasterSavingState) {
                          return const Center(
                              child: CircularProgressIndicator(
                            color: Colors.white,
                          ));
                        }
                        return Text(
                          designContr.isEdit ? "Update" : 'Save',
                          style:
                              TextStyle(color: Colors.white, fontSize: 12.sp),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
          Expanded(
            child: BlocConsumer<DesignationMasterBloc, DesignationMasterState>(
              listener: (context, state) {
                if (state is DesignationMasterGotAllErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is DesignationMasterFieldErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                } else if (state is DesignationMasterSaveSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                } else if (state is DesignationMasterDeleteSuccessState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: true);
                } else if (state is DesignationMasterDeleteErrorState) {
                  AppConstants.customSnackBar(
                      ctx: context, msg: state.msg, isSuccess: false);
                }
              },
              builder: (context, state) {
                if (state is DesignationMasterGettingAllState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return designContr.designationList.isEmpty
                    ? const Center(
                        child: Text("No Data"),
                      )
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: ListView.separated(
                          itemCount: designContr.designationList.length,
                          separatorBuilder: (context, index) => SizedBox(
                            height: 10.h,
                          ),
                          itemBuilder: (context, index) {
                            final data = designContr.designationList[index];
                            return Container(
                              // margin: EdgeInsets.symmetric(horizontal: 20.h),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10))),
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10.h),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Designation Name ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(width: 0.02.sw),
                                            Text(
                                              ": ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black.withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(width: 0.02.sw),
                                            Expanded(
                                              child: Text(
                                                "${data["Desig_Name"]}",
                                                softWrap: true,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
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
                                                designContr.add(
                                                    DesignationMasterDeleteClickedEvent(
                                                        id: data["DesigId"]));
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
                                                          side: BorderSide(
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.2)),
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
                                                designContr.add(
                                                    DesignationMasterEditClickedEvent(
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
                            // return GestureDetector(
                            //   onTap: () {},
                            //   child: ListTile(
                            //     tileColor: Colors.grey.shade300,
                            //     trailing: PopupMenuButton(
                            //       itemBuilder: (context) {
                            //         return [
                            //           PopupMenuItem(
                            //               child: Column(
                            //             spacing: 10,
                            //             mainAxisAlignment:
                            //                 MainAxisAlignment.spaceEvenly,
                            //             children: [
                            //               ListTile(
                            //                 onTap: () {
                            //                   Navigator.of(context).pop();
                            //                   designContr.add(
                            //                       DesignationMasterEditClickedEvent(
                            //                           data: data));
                            //                 },
                            //                 title: const Row(
                            //                   spacing: 10,
                            //                   children: [
                            //                     Icon(
                            //                       Icons.edit,
                            //                       color: Colors.black,
                            //                     ),
                            //                     Text("Edit")
                            //                   ],
                            //                 ),
                            //               ),
                            //               ListTile(
                            //                 onTap: () {
                            //                   Navigator.of(context).pop();
                            //                   designContr.add(
                            //                       DesignationMasterDeleteClickedEvent(
                            //                           id: data["DesigId"]));
                            //                 },
                            //                 title: const Row(
                            //                   spacing: 10,
                            //                   children: [
                            //                     Icon(
                            //                       Icons.delete,
                            //                       color: Colors.red,
                            //                     ),
                            //                     Text(
                            //                       "Delete",
                            //                       style: TextStyle(
                            //                           color: Colors.red),
                            //                     )
                            //                   ],
                            //                 ),
                            //               ),
                            //             ],
                            //           )),
                            //         ];
                            //       },
                            //     ),
                            //     title: Row(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: [
                            //         Center(
                            //           child: Text(
                            //             data["Desig_Name"],
                            //             style: TextStyle(
                            //               color:
                            //                   designContr.selectedIndex == index
                            //                       ? Colors.white
                            //                       : Colors.black,
                            //               fontSize: 16,
                            //             ),
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // );
                          },
                        ),
                      );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
