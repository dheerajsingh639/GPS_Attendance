part of 'admin_settings_bloc.dart';

sealed class AdminSettingsState {}

final class AdminSettingsInitialState extends AdminSettingsState {}

final class AdminSettingsPayClickedState extends AdminSettingsState {}

final class AdminSettingsLunchUrlErrorState extends AdminSettingsState {
  final String msg;

  AdminSettingsLunchUrlErrorState({required this.msg});
}

final class AdminSettingsFieldErrorState extends AdminSettingsState {
  final String msg;

  AdminSettingsFieldErrorState({required this.msg});
}

final class AdminSettingsChangeErrorState extends AdminSettingsState {
  final String msg;

  AdminSettingsChangeErrorState({required this.msg});
}

final class AdminSettingsChangingState extends AdminSettingsState {}

final class AdminSettingsChangeSuccessState extends AdminSettingsState {
  final String msg = "Password Changed successfully";
}
