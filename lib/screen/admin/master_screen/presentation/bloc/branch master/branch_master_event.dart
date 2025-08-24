abstract class BranchMasterEvent {}

class BranchMastergetAllBranchEvent extends BranchMasterEvent {}

class BranchMasterGetAllCompanyEvent extends BranchMasterEvent {}

class BranchMasterGetCurrentLatitudeEvent extends BranchMasterEvent {}

class BranchMasterGetCurrentLongitudeEvent extends BranchMasterEvent {}

class BranchMasterClearVariableEvent extends BranchMasterEvent {}

class BranchMasterSaveClickedEvent extends BranchMasterEvent {}

class BranchMasterEditClickedEvent extends BranchMasterEvent {
  final dynamic data;

  BranchMasterEditClickedEvent({required this.data});
}

class BranchMasterDeletedClickedEvent extends BranchMasterEvent {
  final int id;

  BranchMasterDeletedClickedEvent({required this.id});
}
