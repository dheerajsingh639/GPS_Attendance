part of 'face_match_image_bloc.dart';

@immutable
abstract class FaceMatchState {}

class FaceMatchInitial extends FaceMatchState {}

class FaceMatchLoading extends FaceMatchState {}

class FaceMatchSuccess extends FaceMatchState {
  final String similarity;

  FaceMatchSuccess(this.similarity);
}

class FaceMatchFailure extends FaceMatchState {
  final String error;

  FaceMatchFailure(this.error);
}
