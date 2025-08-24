import 'package:biometrics/screen/authentication/singup_screen/data/repositories/singup_api.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
part 'signup_event.dart';
part 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  SignupBloc() : super(SignupInitial()) {
    on<SendOtpEvent>((event, emit) async {
      // emit(SignupLoading());
      try {
        final email = event.email.trim();
        final phone = event.phone.trim();

        // Validate email and phone
        if (email.isEmpty) {
          emit(SignupError('Please enter your email.'));
          return;
        }
        if (phone.isEmpty) {
          emit(SignupError('Please enter your phone.'));
          return;
        }

        await singupApi.sendOtp(email, phone);
        emit(ShowOtpDialogState());
      } on DioException catch (e) {
        final errorMessage =
            e.response?.data["message"] ?? "An unknown error occurred";
        ////print("DioException: $errorMessage");
        emit(SignupError(errorMessage));
      } catch (error) {
        emit(SignupError(error.toString()));
      }
    });

    on<VerifyOtpEvent>((event, emit) async {
      emit(SignupLoading());
      try {
        bool isVerified =
            await singupApi.verifyOtp(event.email, event.phone, event.otp);
        if (isVerified) {
          emit(OtpVerifiedState());
        } else {
          emit(SignupError("OTP verification failed"));
        }
      } catch (error) {
        emit(SignupError(error.toString()));
      }
    });

    on<RegisterUserEvent>((event, emit) async {
      emit(SignupLoading()); // Set loading state

      try {
        final email = event.email.trim();
        final phone = event.phone.trim();
        final password = event.password.trim();
        final companyName = event.companyName.trim();
        final corporateID = event.corporateId.trim();
        // final loginName = event.loginName.trim();
        final userName = event.userName.trim();

        // Validate all fields
        if (email.isEmpty) {
          emit(SignupError('Please enter your email.'));
          return;
        } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
          emit(SignupError('Please enter a valid email.'));
          return;
        } else if (phone.isEmpty) {
          emit(SignupError('Please enter your phone.'));
          return;
        } else if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
          emit(SignupError('Please enter a valid phone number.'));
          return;
        } else if (password.isEmpty) {
          emit(SignupError('Please enter your password.'));
          return;
        } else if (password.length < 6) {
          emit(SignupError('Password must be at least 6 characters long.'));
          return;
        } else if (companyName.isEmpty) {
          emit(SignupError('Please enter your company name.'));
          return;
        } else if (corporateID.isEmpty) {
          emit(SignupError('Please enter your corporate ID.'));
          return;
          // } else if (loginName.isEmpty) {
          //   emit(SignupError('Please enter your login name.'));
          //   return;
        } else if (userName.isEmpty) {
          emit(SignupError('Please enter your user name.'));
          return;
        }

        // All validations passed, register the user
        final result = await singupApi.registerUser(
            companyNameController: companyName,
            corporateIdController: corporateID,
            emailController: email,
            passwordController: password,
            phoneController: phone,
            usernameController: userName);

        if (result) {
          emit(SignupSuccess());
        } else {
          emit(SignupError("This credentials already exist"));
        }
      } catch (error) {
        emit(SignupError(error.toString()));
      }
    });
  }
}
