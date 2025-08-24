part of 'admin_settings_bloc.dart';

sealed class AdminSettingsEvent {}

final class AdminSettingsContactByEmailClickedEvent
    extends AdminSettingsEvent {}

final class AdminSettingsContactByPhoneClickedEvent
    extends AdminSettingsEvent {}

final class AdminSettingsContactByPrivacyClickedEvent
    extends AdminSettingsEvent {}

final class AdminSettingsPayClickedEvent extends AdminSettingsEvent {}

final class AdminSettingsLogoutClickedEvent extends AdminSettingsEvent {}

final class AdminSettingsChangePasswordClickedEvent
    extends AdminSettingsEvent {}

final class AdminSettingsPayRedirectEvent extends AdminSettingsEvent {}
