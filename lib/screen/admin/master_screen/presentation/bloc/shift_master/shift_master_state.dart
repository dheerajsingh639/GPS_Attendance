abstract class ShiftMasterState {}

class ShiftMasterInitialState extends ShiftMasterState {}

///getting Shift////

class ShiftMasterGettingAllShiftState extends ShiftMasterState {}

class ShiftMasterGotAllShiftErrorState extends ShiftMasterState {
  final String msg = "Error while Getting All Shift";
}

class ShiftMasterGotAllShiftSuccessState extends ShiftMasterState {}

/// getting shift end here///

///getting half day Shift////

class ShiftMasterGettingAllHalfDayShiftState extends ShiftMasterState {}

class ShiftMasterGotAllHalfDayShiftSuccessState extends ShiftMasterState {}

/// getting shift end here///

/// time related state///

class ShiftMasterMMSSInvalidSecondState extends ShiftMasterState {}

class ShiftMasterClearDurationState extends ShiftMasterState {}

class ShiftMasterCheckDurationState extends ShiftMasterState {}

class ShiftMasterMMSSConvertedState extends ShiftMasterState {}

///tinme related end here///

class ShiftMasterSecondWeekOffChangedState extends ShiftMasterState {}

class ShiftMasterVaribleClearedState extends ShiftMasterState {}

class ShiftMasterFieldErrorState extends ShiftMasterState {
  final String msg;

  ShiftMasterFieldErrorState({required this.msg});
}

class ShiftMasterSavingState extends ShiftMasterState {}

class ShiftMasterSaveErrorState extends ShiftMasterState {
  final String msg;

  ShiftMasterSaveErrorState({required this.msg});
}

class ShiftMasterSaveSuccessState extends ShiftMasterState {
  final String msg;

  ShiftMasterSaveSuccessState({required this.msg});
}

class ShiftMasterEditClickedState extends ShiftMasterState {}

//// delete shift /////
class ShiftMasterDeleteSuccessState extends ShiftMasterState {
  final String msg = "Shift Deleted Succesfully";
}

class ShiftMasterDeleteErrorState extends ShiftMasterState {
  final String msg = "Error while Deleting Shift";
}
