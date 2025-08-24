part of 'office_time_policy_bloc.dart';

abstract class OfficeTimePolicyEvent {}

class OfficeTimePolicyGetAllEvent extends OfficeTimePolicyEvent {}

class OfficeTimePolicyClearVariableEvent extends OfficeTimePolicyEvent {}

class OfficeTimePolicyCheckBoxChangedEvent extends OfficeTimePolicyEvent {
  final int number;

  OfficeTimePolicyCheckBoxChangedEvent({required this.number});
}

class OfficeTimePolicyRadioButtonChangedEvent extends OfficeTimePolicyEvent {
  final int number;

  OfficeTimePolicyRadioButtonChangedEvent({required this.number});
}

class OfficeTimePolicyTimeSelectedEvent extends OfficeTimePolicyEvent {
  final int num, hour, minute;

  OfficeTimePolicyTimeSelectedEvent(
      {required this.num, required this.hour, required this.minute});
}

class OfficeTimePolicySaveClickedEvent extends OfficeTimePolicyEvent {}

class OfficeTimePolicyDeleteClickedEvent extends OfficeTimePolicyEvent {
  final int id;

  OfficeTimePolicyDeleteClickedEvent({required this.id});
}

class OfficeTimePolicyEditClickedEvent extends OfficeTimePolicyEvent {
  final dynamic data;

  OfficeTimePolicyEditClickedEvent({required this.data});
}
