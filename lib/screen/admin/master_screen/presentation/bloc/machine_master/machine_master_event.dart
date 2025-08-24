part of 'machine_master_bloc.dart';

sealed class MachineMasterEvent {}

final class MachineMasterGetAllMachineEvent extends MachineMasterEvent {}

final class MachineMasterGetAllBranchEvent extends MachineMasterEvent {}

final class MachineMasterGetAllDeviceModelEvent extends MachineMasterEvent {}

// final class MachineMasterGetAllDeviceEvent extends MachineMasterEvent {}

// final class MachineMasterRadioChangedEvent extends MachineMasterEvent {}

final class MachineMasterBranchSelectedEvent extends MachineMasterEvent {
  final int id;

  MachineMasterBranchSelectedEvent({required this.id});
}

final class MachineMasterGetDevicePortEvent extends MachineMasterEvent {
  final String? model;

  MachineMasterGetDevicePortEvent({this.model});
}

final class MachineMasterVariableClearEvent extends MachineMasterEvent {}

final class MachineMasterDropDownChangedEvent extends MachineMasterEvent {}

final class MachineMasterSaveClickedEvent extends MachineMasterEvent {}

final class MachineMasterEditClickedEvent extends MachineMasterEvent {
  final dynamic data;

  MachineMasterEditClickedEvent({required this.data});
}

final class MachineMasterDeleteClickedEvent extends MachineMasterEvent {
  final dynamic data;

  MachineMasterDeleteClickedEvent({required this.data});
}
