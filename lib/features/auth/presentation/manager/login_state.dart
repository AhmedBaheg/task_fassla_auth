part of 'login_bloc.dart';

sealed class LoginState {
  const LoginState();
}

final class LoginInitialState extends LoginState {
  const LoginInitialState();
}

final class LoginLoadingState extends LoginState {
  const LoginLoadingState();
}

final class LoginSuccessState extends LoginState {
  final UserEntity userEntity;

  const LoginSuccessState(this.userEntity);
}

final class LoginFailureState extends LoginState {
  final String errorMessage;

  const LoginFailureState(this.errorMessage);
}
