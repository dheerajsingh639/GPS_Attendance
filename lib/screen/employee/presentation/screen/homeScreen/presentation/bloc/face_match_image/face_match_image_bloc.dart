import 'package:biometrics/screen/employee/presentation/screen/homeScreen/data/repository/employee_home_screen_api.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
// import 'package:flutter_face_api/face_api.dart' as Regula;

part 'face_match_image_event.dart';
part 'face_match_image_state.dart';

class FaceMatchBloc extends Bloc<FaceMatchEvent, FaceMatchState> {
  FaceMatchBloc() : super(FaceMatchInitial()) {
    on<FetchFaceMatchPhoto>((event, emit) async {
      emit(FaceMatchLoading());
      try {
        final base64Image = await EmployeeHomeScreenApi.getMatchesPhoto();
        emit(FaceMatchSuccess(base64Image));
      } catch (e) {
        emit(FaceMatchFailure(e.toString()));
      }
    });
  }
}
