// In lib/src/features/auth/application/login_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginInitial());

  void toggleRememberMe(bool newValue) {
    emit(state.copyWith(isRememberMeChecked: newValue));
  }

  Future<void> login(String email, String password) async {
    emit(LoginLoading(isRememberMeChecked: state.isRememberMeChecked));
    try {
      // Simulate a network request
      await Future.delayed(const Duration(seconds: 2));

      if (email == 'test@example.com') {
        if (password == 'Password123!') {
          emit(LoginSuccess(message: 'Login successful!', isRememberMeChecked: state.isRememberMeChecked));
        } else {
          emit(LoginFailure(error: 'Contraseña incorrecta. Inténtalo de nuevo.', isRememberMeChecked: state.isRememberMeChecked));
        }
      } else {
        emit(LoginFailure(error: 'El correo electrónico no está registrado.', isRememberMeChecked: state.isRememberMeChecked));
      }
    } catch (e) {
      emit(LoginFailure(error: e.toString(), isRememberMeChecked: state.isRememberMeChecked));
    }
  }
}