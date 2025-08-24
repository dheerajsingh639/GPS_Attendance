abstract class EmployeeMasterEvent {}

final class EmployeeMasterClearVariableEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetAllEmployeesEvent extends EmployeeMasterEvent {}

final class EmployeeMasterSearchEmployeesEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetAllCompanyEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetAllBranchEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetAllDeptartmentEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetAllDesignationEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetAllShiftEvent extends EmployeeMasterEvent {}

final class EmployeeMasterIdAssignEvent extends EmployeeMasterEvent {
  final int num;
  final String id;

  EmployeeMasterIdAssignEvent({required this.num, required this.id});
}

final class EmployeeMasterAssignBranchIdEvent extends EmployeeMasterEvent {
  final List<String> data;

  EmployeeMasterAssignBranchIdEvent({
    required this.data,
  });
}

final class EmployeeMasterGetAllOfficePolicyEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetShiftDetailsEvent extends EmployeeMasterEvent {
  final String id;

  EmployeeMasterGetShiftDetailsEvent({required this.id});
}

final class EmployeeMasterShiftChangeCheckBoxEvent extends EmployeeMasterEvent {
  final int index;

  EmployeeMasterShiftChangeCheckBoxEvent({required this.index});
}

final class EmployeeMasterCheckBoxChangedEvent extends EmployeeMasterEvent {
  final int num;

  EmployeeMasterCheckBoxChangedEvent({required this.num});
}

final class EmployeeMasterImagePickerClickedEvent extends EmployeeMasterEvent {}

final class EmployeeMasterSaveClickedEvent extends EmployeeMasterEvent {}

final class EmployeeMasterGetProfileEvent extends EmployeeMasterEvent {
  final String empCode;

  EmployeeMasterGetProfileEvent({required this.empCode});
}

final class EmployeeMasterEditClickedEvent extends EmployeeMasterEvent {
  final dynamic data;

  EmployeeMasterEditClickedEvent({required this.data});
}

final class EmployeeMasterGetEmployeeDetailsEvent extends EmployeeMasterEvent {
  final int id;

  EmployeeMasterGetEmployeeDetailsEvent({required this.id});
}

final class EmployeeMasterDeleteClickedEvent extends EmployeeMasterEvent {
  final int id;

  EmployeeMasterDeleteClickedEvent({required this.id});
}
