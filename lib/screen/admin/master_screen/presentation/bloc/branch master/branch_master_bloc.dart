import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/branch_master/branch_master_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/branch_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/company_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/branch%20master/branch_master_state.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class BranchMasterBloc extends Bloc<BranchMasterEvent, BranchMasterState> {
  BranchMasterBloc() : super(BranchMasterInitialState()) {
    on<BranchMastergetAllBranchEvent>(
      (event, emit) async {
        try {
          emit(BranchMasterLoadingAllBranchState());
          branchList = await BranchMasterApi.getAllBranch();
          emit(BranchMasterGotAllBranchState());
        } catch (e) {
          emit(BranchMasterGotAllBranchErrorState(msg: e.toString()));
        }
      },
    );
    on<BranchMasterGetAllCompanyEvent>(
      (event, emit) async {
        emit(BranchMasterLoadingAllCompanyState());
        companyList = await CompanyMasterApi.getAllCompany();
        if (companyList.isNotEmpty) {
          emit(BranchMasterGotAllCompanyState());
        } else {
          emit(BranchMasterGotAllCompanyErrorState(
              msg:
                  "Error while Getting company or Make Sure that atleast one company is added"));
        }
      },
    );
    on<BranchMasterGetCurrentLatitudeEvent>(
      (event, emit) async {
        final String result = await handleLocationPermission();
        if (result != "Success") {
          emit(BranchMasterGotCurrentLocationErrorState(msg: result));
        } else {
          emit(BranchMasterLoadingCurrentLatitudeState());
          Position position = await Geolocator.getCurrentPosition(
              forceAndroidLocationManager: true,
              desiredAccuracy: LocationAccuracy.high);
          latitudeController.text = position.latitude.toString();
          longitudeController.text = position.longitude.toString();
          latitude = position.latitude;
          longitude = position.longitude;
          emit(BranchMasterGotCurrentLocationState());
        }
      },
    );
    // on<BranchMasterGetCurrentLongitudeEvent>(
    //   (event, emit) async {
    //     final String result = await handleLocationPermission();
    //     if (result != "Success") {
    //       emit(BranchMasterGotCurrentLocationErrorState(msg: result));
    //     } else {
    //       emit(BranchMasterLoadingCurrentLongitudeState());
    //       Position position = await Geolocator.getCurrentPosition(
    //           forceAndroidLocationManager: true,
    //           desiredAccuracy: LocationAccuracy.high);
    //       latitudeController.text  position.latitude.toString();
    //       longitudeController.text = position.longitude.toString();
    //       latitude = position.latitude;
    //       longitude = position.longitude;
    //       emit(BranchMasterGotCurrentLocationState());
    //       //print(latitudeController.text);
    //     }
    //   },
    // );
    on<BranchMasterClearVariableEvent>(
      (event, emit) {
        companyNameController.text = "";
        branchNameController.clear();
        addressController.clear();
        emailController.clear();
        phoneController.clear();
        longitudeController.clear();
        latitudeController.clear();
        areaController.clear();
        companySelected = null;
        dropDownKey.currentState?.clear();
        latitude = null;
        longitude = null;
        idToedit = -1;
        isEdit = false;
        emit(BranchMasterVariableClearedState());
      },
    );
    on<BranchMasterSaveClickedEvent>(
      (event, emit) async {
        if ((companySelected == null) && !isEdit) {
          emit(BranchMasterTextFieldErrorState(
              msg: "Please Enter Company Name"));
        } else if (branchNameController.text.trim().isEmpty) {
          emit(
              BranchMasterTextFieldErrorState(msg: "Please Enter Branch Name"));
        } else if (addressController.text.trim().isEmpty) {
          emit(BranchMasterTextFieldErrorState(msg: "Please Enter Address"));
        } else if (phoneController.text.trim().isNotEmpty &&
            phoneController.text.length != 10) {
          emit(BranchMasterTextFieldErrorState(
              msg: "Please Enter a Valid Phone Number"));
          // } else if (emailController.text.trim().isEmpty) {
          //   emit(BranchMasterTextFieldErrorState(
          //       msg: "Please Enter a Valid Email"));
        } else if (latitudeController.text.trim().isEmpty) {
          emit(BranchMasterTextFieldErrorState(
              msg: "Please Enter the latitude"));
        } else if (longitudeController.text.trim().isEmpty) {
          emit(BranchMasterTextFieldErrorState(msg: "Please Enter longitude"));
        } else if (areaController.text.trim().isEmpty ||
            double.parse(areaController.text.trim()) <= 0) {
          emit(
              BranchMasterTextFieldErrorState(msg: "Please Enter proper area"));
        } else {
          emit(BranchMasterSavingState());
          final obj = BranchMasterApiModal(
              loginName: AppConstants.employeeLoginName!,
              employeeCode: AppConstants.employeeCode!,
              id: idToedit.toString(),
              companyName: companyNameController.text.trim(),
              branchName: branchNameController.text.trim(),
              address: addressController.text.trim(),
              phone: phoneController.text.trim(),
              email: emailController.text.trim(),
              lat: latitudeController.text.trim(),
              long: longitudeController.text.trim(),
              area: areaController.text.trim(),
              chk: "1");
          final result = isEdit
              ? await BranchMasterApi.updateBranch(obj)
              : await BranchMasterApi.insertBranch(obj);
          if (result.runtimeType == bool) {
            emit(BranchMasterSaveSuccessState(
                msg: isEdit ? "Updated Successfully" : "Saved Successfully"));
            add(BranchMasterClearVariableEvent());
            add(BranchMastergetAllBranchEvent());
          } else {
            emit(BranchMasterSaveErrorState(msg: result));
          }
        }
      },
    );
    on<BranchMasterEditClickedEvent>(
      (event, emit) {
        final data = event.data;
        branchNameController.text = data["Branch_Name"];
        addressController.text = data["Address"];
        phoneController.text = data["PhoneNo"];
        emailController.text = data["EmailId"];
        if (data["lat"] != null) {
          latitudeController.text = data["lat"];
          latitude = double.parse(data["lat"]);
        }
        if (data["lat"] == null) {
          latitudeController.clear();
          latitude = null;
        }
        if (data["log"] != null) {
          longitudeController.text = data["log"];
          longitude = double.parse(data["log"]);
        }
        if (data["log"] == null) {
          longitudeController.clear();
          longitude = null;
        }
        areaController.text = data["Arera"] ?? "";
        isEdit = true;
        idToedit = data["CompanyId"];
        emit(BranchMasterEditClickedState());
      },
    );
    on<BranchMasterDeletedClickedEvent>(
      (event, emit) async {
        final result = await BranchMasterApi.deleteBranch(event.id.toString());
        if (result.runtimeType == bool) {
          emit(BranchMasterDeleteSuccessState());
          add(BranchMastergetAllBranchEvent());
        } else {
          emit(BranchMasterDeleteErrorState());
        }
      },
    );
  }

  //// variables ////
  List<dynamic> branchList = [];
  List<dynamic> companyList = [];
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController branchNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController longitudeController = TextEditingController();
  final TextEditingController latitudeController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  double? latitude;
  double? longitude;
  String? companySelected;
  bool isEdit = false;
  int idToedit = -1;
  final dropDownKey = GlobalKey<DropdownSearchState>();

//// functions ////
  Future<String> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return 'Location services are disabled. Please enable the services';
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return 'Location permissions are denied';
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return 'Location permissions are permanently denied, we cannot request permissions.';
    }
    return "Success";
  }
}
