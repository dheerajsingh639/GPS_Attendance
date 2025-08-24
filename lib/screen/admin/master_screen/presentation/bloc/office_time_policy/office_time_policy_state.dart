part of 'office_time_policy_bloc.dart';

abstract class OfficeTimePolicyState {}

final class OfficeTimePolicyInitialState extends OfficeTimePolicyState {}

final class OfficeTimePolicyGettingAllState extends OfficeTimePolicyState {}

final class OfficeTimePolicyGotAllErrorState extends OfficeTimePolicyState {
  final String msg =
      "Error while Getting data(please check the internet connection)";
}

final class OfficeTimePolicyGotAllSuccessState extends OfficeTimePolicyState {}

final class OfficeTimePolicyVariableClearedState
    extends OfficeTimePolicyState {}

//// Saving Related States ////
final class OfficeTimePolicyFieldErrorState extends OfficeTimePolicyState {
  final String msg;
  OfficeTimePolicyFieldErrorState({required this.msg});
}

final class OfficeTimePolicyCheckBoxChangedState
    extends OfficeTimePolicyState {}

final class OfficeTimePolicyTimeSelectedState extends OfficeTimePolicyState {}

final class OfficeTimePolicyRadioButtonChangedState
    extends OfficeTimePolicyState {}

final class OfficeTimePolicySavingState extends OfficeTimePolicyState {}

final class OfficeTimePolicySaveErrorState extends OfficeTimePolicyState {
  final String msg;

  OfficeTimePolicySaveErrorState({required this.msg});
}

final class OfficeTimePolicySaveSuccessState extends OfficeTimePolicyState {
  final String msg;

  OfficeTimePolicySaveSuccessState({required this.msg});
}

///// end here ////
final class OfficeTimePolicyDeleteErrorState extends OfficeTimePolicyState {
  final String msg;

  OfficeTimePolicyDeleteErrorState({required this.msg});
}

final class OfficeTimePolicyDeleteSuccessState extends OfficeTimePolicyState {
  final String msg = "Office Policy Deletd SuccessFully";
}

final class OfficeTimePolicyEditClickedState extends OfficeTimePolicyState {}
