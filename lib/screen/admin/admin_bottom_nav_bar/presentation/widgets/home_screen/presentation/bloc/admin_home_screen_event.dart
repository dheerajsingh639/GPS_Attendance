part of 'admin_home_screen_bloc.dart';

sealed class AdminHomeScreenEvent {}

final class AdminHomeScreenGetEmployeesCountEvent
    extends AdminHomeScreenEvent {}

final class AdminHomeScreenGLicenseRenewEvent extends AdminHomeScreenEvent {}

final class AdminHomeScreenUpdateProfileEvent extends AdminHomeScreenEvent {}

final class AdminHomeScreenUpdateProfileClickedEvent
    extends AdminHomeScreenEvent {}
