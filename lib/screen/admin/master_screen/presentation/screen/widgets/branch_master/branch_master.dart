import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_bloc.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:biometrics/global/colors.dart';
import 'package:dropdown_search/dropdown_search.dart';

class BranchMasterScreen extends StatelessWidget {
  const BranchMasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final branchContr = BlocProvider.of<BranchMasterBloc>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppConstants.customAppBar(
        ctx: context,
        title: 'Branch Master',
      ),
      body: ListView(
        children: [
          branchContr.isEdit
              ? const SizedBox()
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      BlocConsumer<BranchMasterBloc, BranchMasterState>(
                        listener: (context, state) {
                          if (state is BranchMasterGotAllCompanyErrorState) {
                            AppConstants.customSnackBar(
                                ctx: context, msg: state.msg, isSuccess: false);
                          }
                        },
                        builder: (context, state) {
                          return DropdownSearch<String>(
                              key: branchContr.dropDownKey,
                              selectedItem: branchContr.companySelected,
                              decoratorProps: const DropDownDecoratorProps(
                                decoration: InputDecoration(
                                  labelText: 'Company Name',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              compareFn: (item1, item2) {
                                return false;
                              },
                              onChanged: (value) {
                                branchContr.companySelected = value;
                                branchContr.companyNameController.text =
                                    value.toString();
                              },
                              items: (filter, probs) => List.generate(
                                    branchContr.companyList.length,
                                    (index) {
                                      final data =
                                          branchContr.companyList[index];
                                      return data["CompanyName"];
                                    },
                                  ),
                              popupProps: const PopupProps.menu(
                                  searchDelay: Duration(seconds: 0),
                                  searchFieldProps: TextFieldProps(),
                                  showSearchBox: true,
                                  fit: FlexFit.loose,
                                  constraints: BoxConstraints()));
                        },
                      ),
                    ],
                  ),
                ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            controller: branchContr.branchNameController,
            hint: 'Branch Name',
          ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            controller: branchContr.addressController,
            hint: 'Address',
          ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            isNumberOnly: true,
            maxLength: 10,
            controller: branchContr.phoneController,
            hint: 'Phone Number',
          ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            controller: branchContr.emailController,
            hint: 'Email',
          ),
          SizedBox(height: 20.h),
          BlocConsumer<BranchMasterBloc, BranchMasterState>(
            listener: (context, state) {
              if (state is BranchMasterGotCurrentLocationErrorState) {
                AppConstants.customSnackBar(
                    ctx: context, msg: state.msg, isSuccess: false);
              }
            },
            builder: (context, state) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    Expanded(
                      child: AppConstants.customTextField(
                        controller: branchContr.latitudeController,
                        isPadded: true,
                        isNumberOnly: true,
                        hint: 'Latitude',
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: AppConstants.customTextField(
                        isNumberOnly: true,
                        controller: branchContr.longitudeController,
                        isPadded: true,
                        hint: 'Longitude',
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    state is BranchMasterLoadingCurrentLatitudeState
                        ? const CircularProgressIndicator()
                        : IconButton(
                            onPressed: () {
                              branchContr
                                  .add(BranchMasterGetCurrentLatitudeEvent());
                            },
                            icon: Icon(
                              Icons.location_on,
                              size: 35.h,
                              color: appColors.primaryColor,
                            ),
                          )
                  ],
                ),
              );
            },
          ),
          SizedBox(height: 20.h),
          AppConstants.customTextField(
            isNumberOnly: true,
            controller: branchContr.areaController,
            hint: 'Area (in Meter)',
          ),
          SizedBox(height: 30.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {
                    branchContr.add(BranchMasterClearVariableEvent());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.grey),
                    fixedSize: Size(120.w, 35.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: Text(
                    'Reset',
                    style: TextStyle(color: Colors.black, fontSize: 13.sp),
                  ),
                ),
                SizedBox(width: 10.w),
                ElevatedButton(
                  onPressed: () {
                    branchContr.add(BranchMasterSaveClickedEvent());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryColor,
                    fixedSize: Size(120.w, 35.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: BlocConsumer<BranchMasterBloc, BranchMasterState>(
                    listener: (context, state) {
                      if (state is BranchMasterSaveErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      } else if (state is BranchMasterTextFieldErrorState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: false);
                      } else if (state is BranchMasterSaveSuccessState) {
                        AppConstants.customSnackBar(
                            ctx: context, msg: state.msg, isSuccess: true);
                        Navigator.of(context).pop();
                      }
                    },
                    builder: (context, state) {
                      return state is BranchMasterSavingState
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              branchContr.isEdit ? "Update" : 'Save',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 13.sp),
                            );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
