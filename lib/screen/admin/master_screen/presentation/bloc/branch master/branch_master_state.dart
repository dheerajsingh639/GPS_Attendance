abstract class BranchMasterState {}

class BranchMasterInitialState extends BranchMasterState {}

class BranchMasterLoadingAllBranchState extends BranchMasterState {}

class BranchMasterGotAllBranchState extends BranchMasterState {}

class BranchMasterGotAllBranchErrorState extends BranchMasterState {
  final String msg;

  BranchMasterGotAllBranchErrorState({required this.msg});
}

class BranchMasterLoadingAllCompanyState extends BranchMasterState {}

class BranchMasterGotAllCompanyState extends BranchMasterState {}

class BranchMasterGotAllCompanyErrorState extends BranchMasterState {
  final String msg;

  BranchMasterGotAllCompanyErrorState({required this.msg});
}

class BranchMasterLoadingCurrentLatitudeState extends BranchMasterState {}

class BranchMasterLoadingCurrentLongitudeState extends BranchMasterState {}

class BranchMasterGotCurrentLocationErrorState extends BranchMasterState {
  final String msg;

  BranchMasterGotCurrentLocationErrorState({required this.msg});
}

class BranchMasterGotCurrentLocationState extends BranchMasterState {}

class BranchMasterVariableClearedState extends BranchMasterState {}

class BranchMasterSavingState extends BranchMasterState {}

class BranchMasterTextFieldErrorState extends BranchMasterState {
  final String msg;

  BranchMasterTextFieldErrorState({required this.msg});
}

class BranchMasterSaveErrorState extends BranchMasterState {
  final String msg;

  BranchMasterSaveErrorState({required this.msg});
}

class BranchMasterSaveSuccessState extends BranchMasterState {
  final String msg;

  BranchMasterSaveSuccessState({required this.msg});
}

class BranchMasterEditClickedState extends BranchMasterState {}

class BranchMasterDeleteErrorState extends BranchMasterState {
  final String msg = "Error while deleting data";
}

class BranchMasterDeleteSuccessState extends BranchMasterState {
  final String msg = "Deleted Successfully";
}
