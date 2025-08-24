import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/company_master/company_master_insert_company_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/company_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/company_master/company_master_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CompanyMasterBloc extends Bloc<CompanyMasterEvent, CompanyMasterState> {
  CompanyMasterBloc() : super(CompanyMasterInitialState()) {
    on<GetCompanyMasterAllCompanyEvent>(
      (event, emit) async {
        emit(LoadingCompanyMasterAllCompanyState());
        try {
          companyList = await CompanyMasterApi.getAllCompany();
          emit(GotCompanyMasterAllCompanyState());
        } catch (e) {
          emit(GotCompanyMasterAllCompanyErrorState(
              msg: "Error while getting Companies"));
        }
      },
    );
    on<CompanyMasterSaveClickedEvent>(
      (event, emit) async {
        if (companyNameController.text.trim().isEmpty) {
          emit(CompanyMasterSaveClickedErrorState(
              msg: "Please Enter the Company Name"));
        } else if (addressController.text.trim().isEmpty) {
          emit(CompanyMasterSaveClickedErrorState(
              msg: "Please Enter the Address"));
        } else if (emailController.text.trim().isEmpty) {
          emit(CompanyMasterSaveClickedErrorState(
              msg: "Please Enter the Email Id"));
        } else if (phoneController.text.trim().isEmpty ||
            phoneController.text.trim().length != 10) {
          emit(CompanyMasterSaveClickedErrorState(
              msg: "Please Enter as Valid Phone Number"));
        } else {
          emit(LoadingToSaveCompanyMasterState());
          bool result = false;
          if (isEdit) {
            final obj = CompanyMasterInsertCompanyModel(
                loginName: AppConstants.employeeLoginName!,
                userName: AppConstants.employeeCode!,
                companyId: editingCompanyId.toString(),
                companyName: companyNameController.text.trim(),
                address: addressController.text.trim(),
                phone: phoneController.text.trim());
            result = await CompanyMasterApi.updateCompany(obj);
          } else {
            final obj = CompanyMasterInsertCompanyModel(
                loginName: AppConstants.employeeLoginName!,
                userName: AppConstants.employeeCode!,
                companyName: companyNameController.text.trim(),
                address: addressController.text.trim(),
                phone: phoneController.text.trim());
            result = await CompanyMasterApi.insertCompany(obj);
          }
          if (result) {
            emit(CompanyMasterSaveSuccessState());
            add(CompanyMasterClearControllerEvent());
            add(GetCompanyMasterAllCompanyEvent());
          } else {
            emit(CompanyMasterSaveErrorState(msg: "Unable to Save"));
          }
        }
      },
    );
    on<CompanyMasterClearControllerEvent>(
      (event, emit) {
        companyNameController.clear();
        emailController.clear();
        addressController.clear();
        phoneController.clear();
        isEdit = false;
        editingCompanyId = 0;
        emit(CompanyMasterClearControllerState());
      },
    );
    // on<CompanyMasterDisposeControllerEvent>(
    //   (event, emit) {
    //     dispose();
    //     //print("disposed");
    //     // emit(CompanyMasterDisposedControllerState());
    //   },
    // );
    on<CompanyMasterEditClickedEvent>(
      (event, emit) {
        companyNameController.text = event.data["CompanyName"];
        addressController.text = event.data["Address"];
        phoneController.text = event.data["PhoneNo"];
        emailController.text = event.data["EmailId"];
        editingCompanyId = event.data["CompanyID"];
        isEdit = true;
        scrollController.animateTo(0,
            duration: const Duration(seconds: 1), curve: Curves.bounceIn);

        emit(CompanyMasterEditClickedState());
      },
    );
    on<CompanyMasterCompanyDeleteEvent>(
      (event, emit) async {
        final bool result = await CompanyMasterApi.deleteCompany(event.id);
        result
            ? emit(CompanyMasterCompanyDeletedState())
            : emit(CompanyMasterCompanyDeleteErrorState());
        add(GetCompanyMasterAllCompanyEvent());
      },
    );
  }

  //// variables ////
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  List<dynamic> companyList = [];
  bool isEdit = false;
  int editingCompanyId = 0;
  ScrollController scrollController = ScrollController();

//// functions ////

  void dispose() {
    companyNameController.dispose();
    emailController.dispose();
    addressController.dispose();
    phoneController.dispose();
  }
}
