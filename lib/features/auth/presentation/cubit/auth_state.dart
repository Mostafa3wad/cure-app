part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class VerifyLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String message;
  final dynamic data;

  AuthSuccess(this.message, [this.data]);
}

class AuthError extends AuthState {
  final String message;

  AuthError({required this.message});
}

class SignInWithGoogleSuccess extends AuthState {}

class OtpResent extends AuthState {}

class GetProfileDataSuccess extends AuthState {
  final String message;
  final dynamic data;

  GetProfileDataSuccess(this.message, [this.data]);
}

class VerifyRegisterRequired extends AuthState {}

class OtpExpired extends AuthState {
  final String message;

  OtpExpired({required this.message});
}
