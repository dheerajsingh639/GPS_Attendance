abstract class DepartmentMasterState {}

class DepartmentMasterInitialState extends DepartmentMasterState {}

class LoadingAllDepartmentMasterState extends DepartmentMasterState {}

class GotAllDepartmentMasterErrorState extends DepartmentMasterState {
  final String msg;

  GotAllDepartmentMasterErrorState({required this.msg});
}

class GotAllDepartmentMasterState extends DepartmentMasterState {}

class DepartmentMasterResetedState extends DepartmentMasterState {}

class DepartmentMasterEditClickedState extends DepartmentMasterState {}

class SavingDepartmentMasterState extends DepartmentMasterState {}

class DepartmentMasterSaveErrorState extends DepartmentMasterState {
  final String msg;

  DepartmentMasterSaveErrorState({required this.msg});
}

class DepartmentMasterSaveSuccessState extends DepartmentMasterState {}

class DepartmentMasterDeleteErrorState extends DepartmentMasterState {
  final String msg = "Error while Deleting Department";
}

class DepartmentMasterDeleteSuccessState extends DepartmentMasterState {
  final String msg = "Successfully Deleted";
}
