part of 'profile_photo_bloc.dart';

@immutable
sealed class ProfilePhotoEvent {}

final class FetchProfilePhoto extends ProfilePhotoEvent {}

final class UploadProfilePhoto extends ProfilePhotoEvent {
  final String photo;

  UploadProfilePhoto(this.photo);
}

final class SendLocationWithTimerEvent extends ProfilePhotoEvent {}

final class SendLocationWithTimerSubEvent extends ProfilePhotoEvent {}

final class SendLocationWithTimerPauseEvent extends ProfilePhotoEvent {}

final class SendLocationWithTimerResumeEvent extends ProfilePhotoEvent {}

final class StopLocationWithTimerEvent extends ProfilePhotoEvent {}
