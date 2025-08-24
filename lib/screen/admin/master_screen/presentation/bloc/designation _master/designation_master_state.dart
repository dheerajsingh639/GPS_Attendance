abstract class DesignationMasterState {}

class DesignationMasterInitalState extends DesignationMasterState {}

class DesignationMasterGettingAllState extends DesignationMasterState {}

class DesignationMasterGotAllErrorState extends DesignationMasterState {
  final String msg = "Error while getting Designation";
}

class DesignationMasterGotAllState extends DesignationMasterState {}

class DesignationMasterSavingState extends DesignationMasterState {}

class DesignationMasterFieldErrorState extends DesignationMasterState {
  final String msg = "Please add the Designation";
}

class DesignationMasterSaveErrorState extends DesignationMasterState {
  final String msg = "Error while Adding Designation";
}

class DesignationMasterSaveSuccessState extends DesignationMasterState {
  final String msg;

  DesignationMasterSaveSuccessState({required this.msg});
}

class DesignationMasterVariableClearedState extends DesignationMasterState {}

class DesignationMasterDeleteErrorState extends DesignationMasterState {
  final String msg = "Error while Deleting Designation";
}

class DesignationMasterDeleteSuccessState extends DesignationMasterState {
  final String msg = "Deleted Successfully";
}

class DesignationMasterEditClickedState extends DesignationMasterState {}
