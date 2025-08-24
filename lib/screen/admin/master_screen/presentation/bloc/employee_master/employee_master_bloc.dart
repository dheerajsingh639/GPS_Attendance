import 'dart:async';
import 'dart:convert';
import 'package:biometrics/global/constants.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_delete_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_employee_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_photo_api_modal.dart';
import 'package:biometrics/screen/admin/master_screen/data/model/employee_master/employee_master_shift_details_api_model.dart';
import 'package:biometrics/screen/admin/master_screen/data/reporsitory/employee_master_api.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_event.dart';
import 'package:biometrics/screen/admin/master_screen/presentation/bloc/employee_master/employee_master_state.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';

class EmployeeMasterBloc extends Bloc<EmployeeMasterEvent, EmployeeMasterState> {
  EmployeeMasterBloc() : super(EmployeeMasterInitialState()) {

    on<EmployeeMasterClearVariableEvent>(
      (event, emit) {
        clearAll();
        emit(EmployeeMasterVariableClearedState());
      },
    );

    on<EmployeeMasterGetAllEmployeesEvent>(
      (event, emit) async {
        searchController.clear();
        emit(EmployeeMasterGettingAllEmployeesState());
        final result = await EmployeeMasterAPi.getAllEmployees();
        tempEmployeeList.clear();
        employeeList.clear();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllEmployeesState(msg: result));
        } else {
          employeeList.addAll(result);
          tempEmployeeList.addAll(result);
          emit(EmployeeMasterGotAllEmployeesSuccessState());
          // add(EmployeeMasterClearVariableEvent());
          add(EmployeeMasterGetAllCompanyEvent());
          add(EmployeeMasterGetAllBranchEvent());
          add(EmployeeMasterGetAllDeptartmentEvent());
          add(EmployeeMasterGetAllDesignationEvent());
          add(EmployeeMasterGetAllShiftEvent());
          add(EmployeeMasterGetAllOfficePolicyEvent());
        }
      },
    );

    on<EmployeeMasterSearchEmployeesEvent>((event, emit) {
      search();
      emit(EmployeeMasterSearchEmployeesState());
    });

    on<EmployeeMasterGetAllCompanyEvent>(
      (event, emit) async {
        final result = await EmployeeMasterAPi.getAllCompany();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllCompanyState(msg: result));
        } else {
          companyList = result;
          emit(EmployeeMasterGotAllCompanySuccessState());
        }
      },
    );
    on<EmployeeMasterGetAllBranchEvent>(
      (event, emit) async {
        final result = await EmployeeMasterAPi.getAllBranch();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllBranchState(msg: result));
        } else {
          branchList = result;
          emit(EmployeeMasterGotAllBranchSuccessState());
        }
      },
    );
    on<EmployeeMasterGetAllDeptartmentEvent>(
      (event, emit) async {
        final result = await EmployeeMasterAPi.getAllDept();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllDepartmentState(msg: result));
        } else {
          deptList = result;
          emit(EmployeeMasterGotAllDepartmentSuccessState());
        }
      },
    );
    on<EmployeeMasterGetAllDesignationEvent>(
      (event, emit) async {
        final result = await EmployeeMasterAPi.getAllDesignation();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllDesignationState(msg: result));
        } else {
          designationList = result;
          emit(EmployeeMasterGotAllDesignationSuccessState());
        }
      },
    );

    on<EmployeeMasterGetAllShiftEvent>(
      (event, emit) async {
        final result = await EmployeeMasterAPi.getAllShift();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllShiftState(msg: result));
        } else {
          shiftList = result;
          emit(EmployeeMasterGotAllShiftSuccessState());
        }
      },
    );
    on<EmployeeMasterGetAllOfficePolicyEvent>(
      (event, emit) async {
        final result = await EmployeeMasterAPi.getAllOfficeTimePolicy();
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorAllOfficePolicyState(msg: result));
        } else {
          policyList = result;
          emit(EmployeeMasterGotAllOfficePolicySuccessState());
        }
      },
    );

    on<EmployeeMasterGetShiftDetailsEvent>(
      (event, emit) async {
        emit(EmployeeMasterGettingtShiftDetaisState());
        final obj = EmployeeMasterShiftDetailsApiModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id);
        final result = await EmployeeMasterAPi.getShiftDetails(obj);
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotErrorShiftDetailsState(msg: result));
        } else {
          assingingShiftDeatils(result);
          emit(EmployeeMasterGotShiftDetailsSuccessState());
        }
      },
    );
    on<EmployeeMasterIdAssignEvent>(
      (event, emit) async {
        assignId(num: event.num, id: int.parse(event.id));
        emit(EmployeeMasterIdAssignState());
      },
    );
    on<EmployeeMasterAssignBranchIdEvent>(
      (event, emit) async {
        listToString(event.data);
        emit(EmployeeMasterAssignBranchIdState());
      },
    );

    on<EmployeeMasterCheckBoxChangedEvent>((event, emit) {
      if (event.num == 1) {
        allowNotification = !allowNotification;
        print("Notification toggled: $allowNotification");
        emit(EmployeeMasterCheckBoxStateUpdated(allowNotification: allowNotification));
      } else if (event.num == 2) {
        activateGeofencing = !activateGeofencing;
        print("Geofencing toggled: $activateGeofencing");
        emit(EmployeeMasterCheckBoxStateUpdated(activateGeofencing: activateGeofencing));
      }
    });



    on<EmployeeMasterShiftChangeCheckBoxEvent>(
      (event, emit) async {
        if (secondOffDaysList[event.index] == 0) {
          secondOffDaysList[event.index] = event.index + 1;
        } else {
          secondOffDaysList[event.index] = 0;
        }
        emit(EmployeeMasterShiftChangeCheckBoxState());
      },
    );
    on<EmployeeMasterImagePickerClickedEvent>(
      (event, emit) async {
        await pickImage();
        emit(EmployeeMasterImagePickerClickedState());
      },
    );
    on<EmployeeMasterSaveClickedEvent>(
      (event, emit) async {
        final checkField = checkFields();
        if (checkField == "Success") {
          emit(EmployeeMasterSavingState());
          final obj = EmployeeMasterEmployeeModal(
              loginName: AppConstants.employeeLoginName.toString(),
              userName: AppConstants.employeeCode.toString(),
               id: idToEdit,
              employeeCode: empCodeController.text.trim(),
              cardNo: cardNoController.text.trim(),
              employeeName: userNameController.text.trim(),
              companyId: companyId!,
              branchId: branchId!,
              deptId: deptId!,
              desigId: desigId!,
              shiftId: shiftId!,
              shiftCode: shiftController.text.trim(),
              firstoffDay: firstOffDayController.text.trim(),
              secondoffDayType: secondOffdayTypeController.text.trim(),
              secondoffDay: secondOffdayController.text.trim(),
              halfDayShiftId: halfDayShiftController.text.isNotEmpty
                  ? int.parse(halfDayShiftController.text)
                  : 0,
              secondWeekOffDays: secondOffDaysController.text,
              policyId: policyId!,
              allowNotification: allowNotification ? "1" : "0",
              activeGeo: activateGeofencing ? 1 : 0,
              branchAccess: selectedBranchIds != "" ? selectedBranchIds : "0",
              phoneNumber: phoneController.text.trim(),
              basicSalary: (salaryController.text.trim().isNotEmpty
                  ? int.parse(salaryController.text.trim())
                  : 0),
              attendanceMode: allowedAttendanceTypeController.text.trim(),
                  );
          final result = isEdit
              ? await EmployeeMasterAPi.updateEmployee(obj)
              : await EmployeeMasterAPi.insertEmployee(obj);

          if (result.runtimeType == String) {
            emit(EmployeeMasterSaveErrorState(msg: result));
          } else {
            if (result) {
              emit(EmployeeMasterSaveSuccessState(
                  msg:
                      "Employee ${isEdit ? "Updated" : "Added"} Successfully"));
              if (isImageSelected) {
                final obj = EmployeeMasterPhotoApiModal(
                    loginName: AppConstants.employeeLoginName.toString(),
                    employeeIdOfUser: empCodeController.text.trim(),
                    image: imagInBase64);
                await EmployeeMasterAPi.updateEmployeePhoto(obj);
              }
              add(EmployeeMasterGetAllEmployeesEvent());
              add(EmployeeMasterGetAllCompanyEvent());
            } else {
              emit(
                  EmployeeMasterSaveErrorState(msg: "Error while Saving data"));
            }
          }
        } else {
          emit(EmployeeMasterFieldErrorState(msg: checkField));
        }
      },
    );
    on<EmployeeMasterGetEmployeeDetailsEvent>(
      (event, emit) async {
        final obj = EmployeeMasterDeleteModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id);
        final result = await EmployeeMasterAPi.getEmployeeDetails(obj);
        if (result.runtimeType == String) {
          emit(EmployeeMasterGotEmployeeDetailsErrorState(msg: result));
        } else {
          assignBranchAccess(result[0]["branch_access"] ?? "");
          emit(EmployeeMasterGotEmployeeDetailsState());
        }
      },
    );
    on<EmployeeMasterEditClickedEvent>(
      (event, emit) async {
        emit(EmployeeMasterEditLoadingState());
        isLoading = true;
        clearAll();
        // await assigninValues(event.data);

        add(EmployeeMasterGetEmployeeDetailsEvent(id: event.data["empid"]));
        add(EmployeeMasterGetProfileEvent(empCode: event.data["EmpCode"]));
        add(EmployeeMasterGetShiftDetailsEvent(
            id: event.data["shiftid"].toString()));
        await Future.delayed(
          const Duration(milliseconds: 30),
        );
        // emit(EmployeeMasterEditLoadingState());
        await assigninValues(event.data);
        isLoading = false;
        emit(EmployeeMasterEditClickedState());
      },
    );
    on<EmployeeMasterGetProfileEvent>(
      (event, emit) async {
        // emit(EmployeeMasterEditLoadingState());
        final obj = EmployeeMasterPhotoApiModal(
          loginName: AppConstants.employeeLoginName.toString(),
          employeeIdOfUser: event.empCode,
        );
        final result = await EmployeeMasterAPi.getEmployeePhoto(obj);
        if (result.runtimeType == bool) {
          emit(EmployeeMasterGotProfileErrorState(
              msg: "Error while Getting profile"));
        } else {
          imagInBase64 = result;
          isImageSelected = true;
          emit(EmployeeMasterGotProfileState());
        }
      },
    );
    on<EmployeeMasterDeleteClickedEvent>(
      (event, emit) async {
        final obj = EmployeeMasterDeleteModel(
            loginName: AppConstants.employeeLoginName.toString(),
            employeeCode: AppConstants.employeeCode.toString(),
            id: event.id);
        final result = await EmployeeMasterAPi.deleteEmployee(obj);
        if (result.runtimeType == String) {
          emit(EmployeeMasterDeleteErrorState(msg: result));
        } else {
          if (result) {
            emit(EmployeeMasterDeleteSuccessState());
            add(EmployeeMasterGetAllEmployeesEvent());
          } else {
            emit(EmployeeMasterDeleteErrorState(
                msg: "Error while deleting data"));
          }
        }
      },
    );
  }

//////////////////////////////////////////////////////////////////////////////////////////////////////////

  //// variable ////
  TextEditingController searchController = TextEditingController();
  bool isLoading = false;

  ///first part/////
  List<dynamic> employeeList = [];
  List<dynamic> tempEmployeeList = [];
  List<dynamic> companyList = [];
  List<dynamic> branchList = [];
  List<dynamic> deptList = [];
  List<dynamic> designationList = [];

//// second part ///////

  List<dynamic> shiftList = [];
  List<int> secondOffDaysList = [0, 0, 0, 0, 0];
  List<String> secondOffDaysLetterList = ["I", "II", "III", "IV", "V"];
  List<String> days = [
    "None",
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday"
  ];
  List<String> shiftType = ["None", "Half", "Full"];

//// Third part ///////

  List<dynamic> policyList = [];
  List<dynamic> allowedAttendanceType= [AllowedAttendanceType(displayText: "No Use", value: "No Use") , AllowedAttendanceType(displayText: "GPS Attendance", value: "Gps Attendance"), AllowedAttendanceType(displayText: "Face Match", value: "Face Match"),AllowedAttendanceType(displayText: "Geofence Attendance", value: "Geofence Attendance")];

  int? idToEdit;
  bool isEdit = false;
  String imagInBase64 = '';
  bool isImageSelected = false;
  TextEditingController empCodeController = TextEditingController();
  TextEditingController cardNoController = TextEditingController();
  TextEditingController userNameController = TextEditingController();

  TextEditingController companyIdController = TextEditingController();
  int? companyId;

  TextEditingController branchIdController = TextEditingController();
  int? branchId;
  String selectedBranchIds = "";
  final GlobalKey<DropdownSearchState> key = GlobalKey<DropdownSearchState>();

  TextEditingController deptIdController = TextEditingController();
  int? deptId;

  TextEditingController designationController = TextEditingController();
  int? desigId;

///// second part //////

  TextEditingController shiftController = TextEditingController();
  int? shiftId;
  // bool isVisible = false;
  TextEditingController firstOffDayController = TextEditingController();
  TextEditingController secondOffdayTypeController = TextEditingController();
  TextEditingController secondOffdayController = TextEditingController();
  TextEditingController secondOffDaysController = TextEditingController();
  TextEditingController halfDayShiftController = TextEditingController();

  ///////////// third part ///////////////////////
  TextEditingController policyController = TextEditingController();
  TextEditingController allowedAttendanceTypeController = TextEditingController();
  int? policyId;
  AllowedAttendanceType? selectedAttendanceType;
  bool allowNotification = false;
  bool activateGeofencing = false;
  TextEditingController phoneController = TextEditingController();
  TextEditingController temp1Controller = TextEditingController();
  TextEditingController salaryController = TextEditingController();

  // final GlobalKey<FormFieldState> key = GlobalKey<FormFieldState>();

  void clearAll() {
    isEdit = false;
    imagInBase64 = '';
    isImageSelected = false;
    empCodeController.clear();
    cardNoController.clear();
    userNameController.clear();
    companyIdController.clear();
    branchIdController.clear();
    deptIdController.clear();
    designationController.clear();
    companyId = null;
    branchId = null;
    selectedBranchIds = '';
    deptId = null;
    desigId = null;
    idToEdit = null;
    key.currentState?.clear();

    ////// second part /////

    shiftController.clear();
    firstOffDayController.clear();
    secondOffdayTypeController.clear();
    secondOffdayController.clear();
    halfDayShiftController.clear();
    // isVisible = false;
    shiftId = null;

    //////third part ///////

    policyController.clear();
    phoneController.clear();
    temp1Controller.clear();
    salaryController.clear();
    allowNotification = false;
    activateGeofencing = false;
    policyId = null;

    allowedAttendanceTypeController.clear();
    selectedAttendanceType = null;
  }


  void search() {
    employeeList.clear();

    final query = searchController.text.trim().toLowerCase();

    for (final emp in tempEmployeeList) {
      final name  = (emp["EmpName"] ?? "").toString().toLowerCase();
      final code  = (emp["EmpCode"] ?? "").toString().toLowerCase();

      if (name.contains(query) || code.contains(query)) {
        employeeList.add(emp);
      }
    }
  }


  void assignId({required int num, required int id}) {
    if (num == 1) {
      companyId = id;
    } else if (num == 2) {
      branchId = id;
    } else if (num == 3) {
      deptId = id;
    } else if (num == 4) {
      desigId = id;
    } else if (num == 5) {
      shiftId = id;
    } else if (num == 6) {
      policyId = id;
    }
  }

  void listToString(List<String> data) {
    selectedBranchIds = '';
    void findId(String name) {
      for (int i = 0; i < branchList.length; i++) {
        if (branchList[i]["Branch_Name"] == name) {
          selectedBranchIds += "${branchList[i]["BranchId"]},";
          return;
        }
      }
    }

    for (int i = 0; i < data.length; i++) {
      findId(data[i]);
    }
    if (data.isNotEmpty) {
      selectedBranchIds =
          selectedBranchIds.substring(0, selectedBranchIds.length - 1);
    }
    //print(selectedBranchIds);
  }

  void assingingShiftDeatils(List<dynamic> data) {
    // isVisible = true;
    //print("return before${data}");
    if (data.isEmpty) return;
    //print("return after${data}");
    assigningSecondWeekDays(data[0]["SecondWeekOffDays"]);
    firstOffDayController.text = data[0]["FirstOffDay"];
    secondOffdayTypeController.text = data[0]["SecondOffDaytype"];
    secondOffdayController.text = data[0]["SecondOffDay"];
    halfDayShiftController.text = data[0]["HalfDayShiftID"];
    secondOffDaysController.text = (data[0]["SecondWeekOffDays"]);
  }

  void assigningSecondWeekDays(String data) {
    final split = data.split(",");
    secondOffDaysList = [0, 0, 0, 0, 0];
    for (int i = 0; i < split.length - 1; i++) {
      int index = int.parse(split[i]);
      if (index != 0) {
        secondOffDaysList[index - 1] = index;
      }
    }
    //print(secondOffDaysList);
  }

  void checkBoxChange(int number) {
    if (number == 1) {
      allowNotification = !allowNotification;
    } else if (number == 2) {
      activateGeofencing = !activateGeofencing;
    }
  }

  String checkFields() {
    if (empCodeController.text.trim().isEmpty) {
      return "Please Enter the Employee Code";
    } else if (cardNoController.text.trim().isEmpty) {
      return "Please Enter the Card Number";
    } else if (userNameController.text.trim().isEmpty) {
      return "Please Enter the Employee Name";
    } else if (designationController.text.trim().isEmpty) {
      return "Please Enter the Designation Name";
    } else if (companyIdController.text.trim().isEmpty) {
      return "Please Select the company Name";
      // } else if (selectedBranchIds == "") {
      //   return "Please select the branch Access ";
    } else if (branchIdController.text.trim().isEmpty) {
      return "Please Select the Branch Name";
    } else if (deptIdController.text.trim().isEmpty) {
      return "Please Select the Deptarment Name";
    } else if (designationController.text.trim().isEmpty) {
      return "Please Select the Designation Name";
    } else if (shiftController.text.trim().isEmpty) {
      return "Please Select a Shift ";
    } else if (policyController.text.trim().isEmpty) {
      return "Please Select a Policy ";
      // } else if (phoneController.text.trim().isEmpty ||
      //     phoneController.text.trim().length != 10) {
      //   return "Please Enter a valid Phone Number ";
      // } else if (salaryController.text.trim().isEmpty ||
      //     int.parse(salaryController.text.trim()) <= 0) {
      //   return "Please Enter a Valid Basic Salary ";
    }else if (allowedAttendanceTypeController.text.trim().isEmpty) {
      return "Please Select Allowed Attendance type ";
    } 
    return "Success";
  }

  void assignBranchAccess(String data) {
    // print("split=$data");
    if (data.isEmpty) return;
    final split = data.split(",");
    List<String> branchAccess = [];
    findBranch(int id) {
      for (int i = 0; i < branchList.length; i++) {
        if (branchList[i]["BranchId"] == id) {
          return branchList[i]["Branch_Name"];
        }
      }
    }

    for (int i = 0; i < split.length; i++) {
      final res = findBranch(int.parse(split[i]));
      if (res != null) branchAccess.add(res);
    }
    key.currentState?.changeSelectedItems(branchAccess);
  }

  Future<void> assigninValues(dynamic data) async {
    void assignDesignationId({
      String? name,
    }) {
      for (int i = 0; i < designationList.length; i++) {
        if (designationList[i]["Desig_Name"] == name) {
          desigId = designationList[i]["DesigId"];
          return;
        }
      }
    }

    assignDesignationId(name: data["Desig_Name"]);

    isEdit = true;

    idToEdit = data["empid"];
    empCodeController.text = data["EmpCode"];
// Step 1: Normalize the input
final mode = data["AttendanceMode"]?.toString().toLowerCase() ?? "";

// Step 2: Match dynamically against both value and displayText
final matchedEntry = allowedAttendanceType.firstWhere(
  (element) {
    final valueLower = element.value.toLowerCase();
    final displayTextLower = element.displayText.toLowerCase();
    return valueLower.contains(mode) || displayTextLower.contains(mode);
  },
  orElse: () => AllowedAttendanceType(value: "", displayText: ""),
);

// Step 3: Pre-fill controller and selection
if (matchedEntry.value.isNotEmpty) {
  allowedAttendanceTypeController.text = matchedEntry.displayText;
  selectedAttendanceType = matchedEntry;
}
    cardNoController.text = data["CardNo"];
    userNameController.text = data["EmpName"];
    companyIdController.text = data["CompanyName"];
    companyId = data["companyid"];
    branchId = data["Branchid"];
    branchIdController.text = data["Branch_Name"];
    deptId = data["DeptId"];
    deptIdController.text = data["Dept_Name"];
    designationController.text = data["Desig_Name"];
    shiftId = data["shiftid"];
    shiftController.text = data["shiftcode"];
    policyController.text = data["OfficeTimePolicyName"];
    policyId = data["otimepoliceid"];
    activateGeofencing = data["ActiveGeo"].toString() == "1" ? true : false;
    allowNotification =
        data["allownotification"].toString() == "1" ? true : false;
    phoneController.text = data["PhoneNo"] ?? "";
    salaryController.text = data["BasicSalary"] ?? "0";
    // log("Policy =${policyController.text}");
  }

  Future<String> convertImageToBase64(XFile imageFile) async {
    final originalBytes = await imageFile.readAsBytes();

    final compressedBytes = await FlutterImageCompress.compressWithList(
      originalBytes,
      quality: 50,
      minWidth: 500,
      minHeight: 500,
    );

    return base64Encode(compressedBytes);
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      // Compress the image before uploading
      imagInBase64 = await convertImageToBase64(pickedFile);
      isImageSelected = true;
    }
  }
}

class AllowedAttendanceType {
  String displayText;
  String value;

  AllowedAttendanceType({required this.displayText, required this.value});
}