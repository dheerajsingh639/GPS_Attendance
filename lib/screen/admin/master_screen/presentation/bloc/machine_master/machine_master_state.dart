part of 'machine_master_bloc.dart';

sealed class MachineMasterState {}

final class MachineMasterInitialState extends MachineMasterState {}

final class MachineMasterGettingAllMachineState extends MachineMasterState {}

final class MachineMasterGotAllMachineErrorState extends MachineMasterState {
  final String msg;

  MachineMasterGotAllMachineErrorState({required this.msg});
}

final class MachineMasterGotAllMachineSuccessState extends MachineMasterState {}

final class MachineMasterGettingAllBranchState extends MachineMasterState {}

final class MachineMasterGotAllBranchErrorState extends MachineMasterState {
  final String msg;

  MachineMasterGotAllBranchErrorState({required this.msg});
}

final class MachineMasterGotAllBranchSuccessState extends MachineMasterState {}

final class MachineMasterGettingAllDeviceModelState
    extends MachineMasterState {}

final class MachineMasterGotAllDeviceModelErrorState
    extends MachineMasterState {
  final String msg;

  MachineMasterGotAllDeviceModelErrorState({required this.msg});
}

final class MachineMasterGotAllDeviceModelSuccessState
    extends MachineMasterState {}

final class MachineMasterGotDeviceModelPortErrorState
    extends MachineMasterState {
  final String msg;

  MachineMasterGotDeviceModelPortErrorState({required this.msg});
}

final class MachineMasterGotDevicePortSuccessState extends MachineMasterState {}

// final class MachineMasterRadioChangedState extends MachineMasterState {}

final class MachineMasterVariableClearedState extends MachineMasterState {}

final class MachineMasterDropDownChangedState extends MachineMasterState {}

final class MachineMasterFieldErrorState extends MachineMasterState {
  final String msg;

  MachineMasterFieldErrorState({required this.msg});
}

final class MachineMasterSavingState extends MachineMasterState {}

final class MachineMasterSaveErrorState extends MachineMasterState {
  final String msg;

  MachineMasterSaveErrorState({required this.msg});
}

final class MachineMasterSaveSuccessState extends MachineMasterState {
  final String msg;

  MachineMasterSaveSuccessState({required this.msg});
}

final class MachineMasterEditClickedState extends MachineMasterState {}

final class MachineMasterDeleteSuccessState extends MachineMasterState {
  final String msg = "Device Deleted SuccessFully";
}

final class MachineMasterDeleteErrorState extends MachineMasterState {
  final String msg;

  MachineMasterDeleteErrorState({required this.msg});
}
