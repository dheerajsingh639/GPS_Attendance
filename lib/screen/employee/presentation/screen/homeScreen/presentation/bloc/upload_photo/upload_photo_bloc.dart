// import 'dart:convert';
// import 'package:biometrics/screen/authentication/bottom_nav_bar/presentation/screen/homeScreen/data/repository/employee_home_screen_api.dart';
// import 'package:bloc/bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:meta/meta.dart';

// part 'upload_photo_event.dart';
// part 'upload_photo_state.dart';

// class UploadPhotoBloc extends Bloc<UploadPhotoEvent, UploadPhotoState> {
//   UploadPhotoBloc() : super(UploadPhotoInitial()) {
//     on<CaptureAndUploadPhotoEvent>((event, emit) async {
//       try {
//         emit(UploadPhotoLoading());

//         final ImagePicker picker = ImagePicker();
//         final XFile? image = await picker.pickImage(
//           source: ImageSource.camera,
//           preferredCameraDevice: CameraDevice.front,
//         );

//         if (image != null) {
//           final bytes = await image.readAsBytes();
//           final base64Image = base64Encode(bytes);
//           final result =
//               await EmployeeHomeScreenApi.UploadBase64Photo(base64Image);

//           emit(UploadPhotoSuccess(result));
//         } else {
//           emit(UploadPhotoError('Image capture failed.'));
//         }
//       } catch (e) {
//         emit(UploadPhotoError(e.toString()));
//       }
//     });
//   }
// }
