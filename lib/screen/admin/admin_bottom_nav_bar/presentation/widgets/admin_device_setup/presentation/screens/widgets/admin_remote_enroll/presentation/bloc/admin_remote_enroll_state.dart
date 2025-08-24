part of 'admin_remote_enroll_bloc.dart';

sealed class AdminRemoteEnrollState {}

final class AdminRemoteEnrollInitialState extends AdminRemoteEnrollState {}

final class AdminRemoteEnrollFieldErrorState extends AdminRemoteEnrollState {
  final String msg;

  AdminRemoteEnrollFieldErrorState({required this.msg});
}

final class AdminRemoteEnrollFieldSecondPartErrorState
    extends AdminRemoteEnrollState {
  final String msg;

  AdminRemoteEnrollFieldSecondPartErrorState({required this.msg});
}

final class AdminRemoteEnrollConnectingState extends AdminRemoteEnrollState {}

final class AdminRemoteEnrollConnectSuccessState
    extends AdminRemoteEnrollState {}

final class AdminRemoteEnrollConnectErrorState extends AdminRemoteEnrollState {
  final String msg;

  AdminRemoteEnrollConnectErrorState({required this.msg});
}

final class AdminRemoteEnrollRemoteConnectingState
    extends AdminRemoteEnrollState {}

final class AdminRemoteEnrollRemoteConnectSuccessState
    extends AdminRemoteEnrollState {
  final String msg = "Remote Enroll Success";
}

final class AdminRemoteEnrollRemoteConnectErrorState
    extends AdminRemoteEnrollState {
  final String msg;

  AdminRemoteEnrollRemoteConnectErrorState({required this.msg});
}

final class AdminRemoteEnrollClearAllState extends AdminRemoteEnrollState {}
