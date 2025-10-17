// In lib/src/features/auth/application/login_state.dart
import 'package:flutter/foundation.dart';

@immutable
abstract class LoginState {
  final bool isRememberMeChecked;

  const LoginState({this.isRememberMeChecked = false});

  LoginState copyWith({bool? isRememberMeChecked});
}

class LoginInitial extends LoginState {
  const LoginInitial({super.isRememberMeChecked});

  @override
  LoginInitial copyWith({bool? isRememberMeChecked}) {
    return LoginInitial(
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
    );
  }
}

class LoginLoading extends LoginState {
  const LoginLoading({super.isRememberMeChecked});

  @override
  LoginLoading copyWith({bool? isRememberMeChecked}) {
    return LoginLoading(
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
    );
  }
}

class LoginSuccess extends LoginState {
  final String message;

  const LoginSuccess({required this.message, super.isRememberMeChecked});

  @override
  LoginSuccess copyWith({bool? isRememberMeChecked}) {
    return LoginSuccess(
      message: message,
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
    );
  }
}

class LoginFailure extends LoginState {
  final String error;

  const LoginFailure({required this.error, super.isRememberMeChecked});

  @override
  LoginFailure copyWith({bool? isRememberMeChecked}) {
    return LoginFailure(
      error: error,
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
    );
  }
}