part of 'profile_photo_bloc.dart';

@immutable
sealed class ProfilePhotoState {}

final class ProfilePhotoInitial extends ProfilePhotoState {}

final class ProfilePhotoLoading extends ProfilePhotoState {}

final class ProfilePhotoLoaded extends ProfilePhotoState {
  final EmployeePhotoResponse userResponse;

  ProfilePhotoLoaded(this.userResponse);
}

final class ProfilePhotoUploading extends ProfilePhotoState {}

// final class BackGroundServiceRunningState extends ProfilePhotoState {}

final class NotificationPermissionDeniedState extends ProfilePhotoState {}

final class EmployeeLogoutState extends ProfilePhotoState {
  final String message = "Another User Logged in Using This Credentials";
}

final class ProfilePhotoError extends ProfilePhotoState {

  final String message;
  final EmployeePhotoResponse? userResponse;

  ProfilePhotoError(this.message, {this.userResponse});
}
