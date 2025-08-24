abstract class DesignationMasterEvent {}

class DesignationMasterGetAllEvent extends DesignationMasterEvent {}

class DesignationMasterSaveClickedEvent extends DesignationMasterEvent {}

class DesignationMasterClearVariableEvent extends DesignationMasterEvent {}

class DesignationMasterDeleteClickedEvent extends DesignationMasterEvent {
  final int id;

  DesignationMasterDeleteClickedEvent({required this.id});
}

class DesignationMasterEditClickedEvent extends DesignationMasterEvent {
  final dynamic data;

  DesignationMasterEditClickedEvent({required this.data});
}
