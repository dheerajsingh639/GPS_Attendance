import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:biometrics/global/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class CompanyMasterScreen extends StatelessWidget {
  const CompanyMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final companyContr = context.watch<CompanyMasterBloc>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
        ctx: context,
        title: "Company Master",
      ),
      body: ListView(
        controller: companyContr.scrollController,
        children: [
          SizedBox(height: 20.h),
          AppConstants.customTextField(
              controller: companyContr.companyNameController,
              hint: "Company Name"),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            controller: companyContr.addressController,
            hint: 'Address',
          ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            controller: companyContr.emailController,
            hint: 'Email ID',
          ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
              controller: companyContr.phoneController,
              maxLength: 10,
              isNumberOnly: true,
              hint: "Phone Number"),
          SizedBox(height: 30.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      companyContr.add(CompanyMasterClearControllerEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: const BorderSide(),
                      fixedSize: Size(120.w, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      'Reset',
                      style: TextStyle(color: Colors.black, fontSize: 12.sp),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: BlocConsumer<CompanyMasterBloc, CompanyMasterState>(
                    listener: (context, state) {
                      if (state is CompanyMasterSaveClickedErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      } else if (state is CompanyMasterSaveErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      } else if (state is CompanyMasterSaveSuccessState) {
                        AppConstants.customSnackBar(
                            ctx: context,
                            msg: companyContr.isEdit
                                ? "Update Success"
                                : "Save Success",
                            isSuccess: true);
                      }
                    },
                    builder: (context, state) {
                      if (state is LoadingToSaveCompanyMasterState) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      return ElevatedButton(
                        onPressed: () {
                          companyContr.add(CompanyMasterSaveClickedEvent());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryColor,
                          fixedSize: Size(120.w, 40.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        child: Text(
                          companyContr.isEdit ? "Update" : 'Save',
                          style:
                              TextStyle(color: Colors.white, fontSize: 12.sp),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          BlocConsumer<CompanyMasterBloc, CompanyMasterState>(
            listener: (context, state) {
              if (state is GotCompanyMasterAllCompanyErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              } else if (state is CompanyMasterCompanyDeletedState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: true);
              } else if (state is CompanyMasterCompanyDeleteErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            },
            builder: (context, state) {
              if (state is LoadingCompanyMasterAllCompanyState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return companyContr.companyList.isEmpty
                  ? const Center(child: Text("No Data"))
                  : Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: companyContr.companyList.length,
                          separatorBuilder: (context, index) {
                            return SizedBox(
                              height: 20.h,
                            );
                          },
                          itemBuilder: (context, index) {
                            final data = companyContr.companyList[index];
                            return Container(
                              // margin: EdgeInsets.symmetric(horizontal: 0.h),
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                      bottom: BorderSide(color: Colors.grey),
                                      top: BorderSide(color: Colors.grey),
                                      right: BorderSide(color: Colors.grey),
                                      left: BorderSide(color: Colors.grey)),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                              // height: MediaQuery.of(context).size.height <= 782
                              //     ? 200.h
                              //     : 185.h,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 13.h),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Company Name ",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: 210.w,
                                          child: Text("${data["CompanyName"]}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      // crossAxisAlignment:
                                      //     CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 100.w,
                                          child: Text("Address",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                        const Text(": "),
                                        SizedBox(
                                          width: 210.w,
                                          child: Text("${data["Address"]}",
                                              style: GoogleFonts.roboto(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                              )),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    // const Divider(),
                                    Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Expanded(
                                              child: ElevatedButton(
                                                  onPressed: () {
                                                    companyContr.add(
                                                        (CompanyMasterCompanyDeleteEvent(
                                                            id: data[
                                                                "CompanyID"])));
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          fixedSize:
                                                              Size(120.w, 40.h),
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            side: BorderSide(),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.r),
                                                          ),
                                                          backgroundColor:
                                                              Colors.white),
                                                  child: Text(
                                                    "Remove",
                                                    style: GoogleFonts.roboto(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 12.sp,
                                                        color: Colors.black),
                                                  )),
                                            ),
                                            SizedBox(
                                              width: 10.w,
                                            ),
                                            Expanded(
                                              child: ElevatedButton(
                                                  onPressed: () {
                                                    companyContr.add(
                                                        CompanyMasterEditClickedEvent(
                                                            data: data));
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          fixedSize:
                                                              Size(120.w, 40.h),
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.r),
                                                          ),
                                                          backgroundColor:
                                                              appColors
                                                                  .primaryColor),
                                                  child: Text(
                                                    "Edit",
                                                    style: GoogleFonts.roboto(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 12.sp,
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
                                  ],
                                ),
                              ),
                            );
                          }),
                    );
            },
          )
        ],
      ),
    );
  }
}
