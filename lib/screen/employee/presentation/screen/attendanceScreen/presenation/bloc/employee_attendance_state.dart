abstract class EmployeeAttendanceState {}

class EmployeeAttendaceInitialState extends EmployeeAttendanceState {}

class EmployeeAttendanceMonthIndexChangedEvent
    extends EmployeeAttendanceState {}

class EmployeeAttendanceGettingstate extends EmployeeAttendanceState {}

class EmployeeAttendanceGotstate extends EmployeeAttendanceState {}

class EmployeeAttendanceGotErrorstate extends EmployeeAttendanceState {
  final String msg;

  EmployeeAttendanceGotErrorstate({required this.msg});
}
