import 'package:flutter/widgets.dart';

abstract class ShiftMasterEvent {}

class ShiftMasterGetAllShiftEvent extends ShiftMasterEvent {}

class ShiftMasterGetAllHalfDayShiftEvent extends ShiftMasterEvent {}

///time related event/////

class ShiftMasterMMSSConverterEvent extends ShiftMasterEvent {
  final String value;
  final TextEditingController controller;

  ShiftMasterMMSSConverterEvent(
      {required this.value, required this.controller});
}

class ShiftMasterClearDurationEvent extends ShiftMasterEvent {}

class ShiftMasterCheckDurationEvent extends ShiftMasterEvent {}

//// end here /////

class ShiftMasterChechBoxChangedEvent extends ShiftMasterEvent {
  final int toChange;

  ShiftMasterChechBoxChangedEvent({required this.toChange});
}

class ShiftMasterClearVaribleEvent extends ShiftMasterEvent {}

class ShiftMasterSaveClickedEvent extends ShiftMasterEvent {}

class ShiftMasterEditClickedEvent extends ShiftMasterEvent {
  final dynamic data;

  ShiftMasterEditClickedEvent({required this.data});
}

class ShiftMasterDeleteClickedEvent extends ShiftMasterEvent {
  final String id;

  ShiftMasterDeleteClickedEvent({required this.id});
}
