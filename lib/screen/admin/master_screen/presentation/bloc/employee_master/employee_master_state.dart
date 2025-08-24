abstract class EmployeeMasterState {}

class EmployeeMasterInitialState extends EmployeeMasterState {}

class EmployeeMasterVariableClearedState extends EmployeeMasterState {}

class EmployeeMasterGettingAllEmployeesState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllEmployeesState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllEmployeesState({required this.msg});
}

class EmployeeMasterGotAllEmployeesSuccessState extends EmployeeMasterState {}

class EmployeeMasterSearchEmployeesState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllCompanyState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllCompanyState({required this.msg});
}

class EmployeeMasterGotAllCompanySuccessState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllBranchState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllBranchState({required this.msg});
}

class EmployeeMasterGotAllBranchSuccessState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllDepartmentState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllDepartmentState({required this.msg});
}

class EmployeeMasterGotAllDepartmentSuccessState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllDesignationState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllDesignationState({required this.msg});
}

class EmployeeMasterGotAllDesignationSuccessState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllShiftState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllShiftState({required this.msg});
}

class EmployeeMasterGotAllShiftSuccessState extends EmployeeMasterState {}

class EmployeeMasterGotErrorAllOfficePolicyState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorAllOfficePolicyState({required this.msg});
}

class EmployeeMasterGotAllOfficePolicySuccessState
    extends EmployeeMasterState {}

class EmployeeMasterGettingtShiftDetaisState extends EmployeeMasterState {}

class EmployeeMasterGotErrorShiftDetailsState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotErrorShiftDetailsState({required this.msg});
}

class EmployeeMasterGotShiftDetailsSuccessState extends EmployeeMasterState {}

class EmployeeMasterCheckBoxChangedState extends EmployeeMasterState {}

class EmployeeMasterIdAssignState extends EmployeeMasterState {}

class EmployeeMasterAssignBranchIdState extends EmployeeMasterState {}

class EmployeeMasterImagePickerClickedState extends EmployeeMasterState {}

class EmployeeMasterShiftChangeCheckBoxState extends EmployeeMasterState {}

class EmployeeMasterFieldErrorState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterFieldErrorState({required this.msg});
}

class EmployeeMasterSavingState extends EmployeeMasterState {}

class EmployeeMasterSaveErrorState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterSaveErrorState({required this.msg});
}

class EmployeeMasterSaveSuccessState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterSaveSuccessState({required this.msg});
}

class EmployeeMasterEditClickedState extends EmployeeMasterState {}

class EmployeeMasterGotEmployeeDetailsState extends EmployeeMasterState {}

class EmployeeMasterEditLoadingState extends EmployeeMasterState {}

class EmployeeMasterGotEmployeeDetailsErrorState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotEmployeeDetailsErrorState({required this.msg});
}

class EmployeeMasterGotProfileState extends EmployeeMasterState {}

class EmployeeMasterGotProfileErrorState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterGotProfileErrorState({required this.msg});
}

class EmployeeMasterDeleteSuccessState extends EmployeeMasterState {
  final String msg = "Employee Deleted Successfully";
}

class EmployeeMasterDeleteErrorState extends EmployeeMasterState {
  final String msg;

  EmployeeMasterDeleteErrorState({required this.msg});
}

class EmployeeMasterCheckBoxStateUpdated extends EmployeeMasterState {
  final bool allowNotification;
  final bool activateGeofencing;

  EmployeeMasterCheckBoxStateUpdated({
    this.allowNotification = false,
    this.activateGeofencing = false,
  });
}
