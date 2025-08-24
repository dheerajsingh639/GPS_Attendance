part of 'holiday_master_bloc.dart';

@immutable
sealed class HolidayMasterEvent {}

class HolidayMasterGetAllHolidayEvent extends HolidayMasterEvent {}

class HolidayMasterVariableClearedEvent extends HolidayMasterEvent {}

class HolidayMasterDateSelectedEvent extends HolidayMasterEvent {
  final DateTime date;

  HolidayMasterDateSelectedEvent({required this.date});
}

class HolidayMasterEmployeesSelectedEvent extends HolidayMasterEvent {
  final List<String> data;

  HolidayMasterEmployeesSelectedEvent({
    required this.data,
  });
}

// class HolidayMasterEmployeeSelectedEvent extends HolidayMasterEvent {
//   final String data;

//   HolidayMasterEmployeeSelectedEvent({
//     required this.data,
//   });
// }

class HolidayMasterSaveClickedEvent extends HolidayMasterEvent {}

class HolidayMasterEditClickedEvent extends HolidayMasterEvent {
  final dynamic data;

  HolidayMasterEditClickedEvent({required this.data});
}

class HolidayMasterDeleteClickedEvent extends HolidayMasterEvent {
  final int id;

  HolidayMasterDeleteClickedEvent({required this.id});
}
