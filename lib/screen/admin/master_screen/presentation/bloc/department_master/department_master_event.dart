abstract class DepartmentMasterEvent {}

class GetAllDepartmentMasterEvent extends DepartmentMasterEvent {}

class DepartmentMasterResetEvent extends DepartmentMasterEvent {}

class DepartmentMasterEditClickedEvent extends DepartmentMasterEvent {
  final dynamic data;

  DepartmentMasterEditClickedEvent({required this.data});
}

class DepartmentMasterSaveClickedEvent extends DepartmentMasterEvent {}

class DepartmentMasterUpdateClickedEvent extends DepartmentMasterEvent {}

class DepartmentMasterDeleteClickedEvent extends DepartmentMasterEvent {
  final int id;

  DepartmentMasterDeleteClickedEvent({required this.id});
}
