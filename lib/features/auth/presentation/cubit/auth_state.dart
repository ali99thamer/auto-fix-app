part of 'auth_cubit.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthSuccess extends AuthState {
  final UserRole role;
  final String email;
  final bool isFirstLogin;
  final User user;
  const AuthSuccess({
    required this.role,
    required this.email,
    this.isFirstLogin = false,
    required this.user,
  });

  @override
  List<Object> get props => [role, email, isFirstLogin];
}

final class AuthEventSuccess extends AuthState {}

final class AuthFailure extends AuthState {
  final Failure failure;
  const AuthFailure({required this.failure});

  @override
  List<Object> get props => [failure];
}

final class OTPSent extends AuthState {}

final class OTPResent extends AuthState {}

final class OTPVerified extends AuthState {}

final class PasswordResetSuccess extends AuthState {}

final class LogOutSuccess extends AuthState {}
