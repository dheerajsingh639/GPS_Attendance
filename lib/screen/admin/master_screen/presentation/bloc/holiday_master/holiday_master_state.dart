part of 'holiday_master_bloc.dart';

@immutable
sealed class HolidayMasterState {}

final class HolidayMasterInitialState extends HolidayMasterState {}

final class HolidayMasterGettingHolidayState extends HolidayMasterState {}

final class HolidayMasterGotHolidayErrorState extends HolidayMasterState {
  final String msg;

  HolidayMasterGotHolidayErrorState({required this.msg});
}

final class HolidayMasterGotHolidaySuccessState extends HolidayMasterState {}

final class HolidayMasterGotEmployeeErrorState extends HolidayMasterState {
  final String msg;

  HolidayMasterGotEmployeeErrorState({required this.msg});
}

final class HolidayMasterGotEmployeeSuccessState extends HolidayMasterState {}

final class HolidayMasterVariableClearedState extends HolidayMasterState {}

final class HolidayMasterDateSelectedState extends HolidayMasterState {}

final class HolidayMasterEmployeeSelectedState extends HolidayMasterState {}

/// saving state ////

final class HolidayMasterFieldErrorState extends HolidayMasterState {
  final String msg;

  HolidayMasterFieldErrorState({required this.msg});
}

final class HolidayMasterSavingState extends HolidayMasterState {}

final class HolidayMasterSaveSuccessState extends HolidayMasterState {
  final String msg;

  HolidayMasterSaveSuccessState({required this.msg});
}

final class HolidayMasterSaveErrorState extends HolidayMasterState {
  final String msg;

  HolidayMasterSaveErrorState({required this.msg});
}

final class HolidayMasterDeleteSuccessState extends HolidayMasterState {
  final String msg = "Holiday Deleted SuccessFully";
}

final class HolidayMasterDeleteErrorState extends HolidayMasterState {
  final String msg;

  HolidayMasterDeleteErrorState({required this.msg});
}

final class HolidayMasterEditClickedState extends HolidayMasterState {}
