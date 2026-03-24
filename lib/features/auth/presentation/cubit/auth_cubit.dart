import 'package:bloc/bloc.dart';
import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/otp_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:car_fix_app/features/auth/domain/usecases/reset_password.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RequestOTPUseCase requestOTPUseCase;
  final VerifyOTPUseCase verifyOTPUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final RegisterUseCase registerUseCase;
  final LogOutUseCase logOutUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.requestOTPUseCase,
    required this.verifyOTPUseCase,
    required this.resetPasswordUseCase,
    required this.registerUseCase,
    required this.logOutUseCase,
  }) : super(AuthInitial());

  // --- دالة موحدة لإصدار الحالات (الآن لا تحتاج لـ AppLocalizations) ---
  void _handleFoldResult<T>(Either<Failure, T> result, AuthState successState) {
    result.fold(
      (failure) => emit(AuthFailure(failure: failure)),
      (_) => emit(successState),
    );
  }

  // --- العمليات (Logic) ---

  Future<void> login(User user) async {
    emit(AuthLoading());
    final result = await loginUseCase(user);

    result.fold(
      (failure) => emit(AuthFailure(failure: failure)),
      (loggedUser) => emit(
        AuthSuccess(
          user: loggedUser,
          role: loggedUser.role == "ADMIN" ? UserRole.admin : UserRole.customer,
          email: loggedUser.email,
          isFirstLogin: loggedUser.isFirstTimeLogin,
        ),
      ),
    );
  }

  Future<void> register(User user) async {
    emit(AuthLoading());
    final result = await registerUseCase(user);
    _handleFoldResult(result, AuthEventSuccess());
  }

  Future<void> logout() async {
    final result = await logOutUseCase();
    _handleFoldResult(result, LogOutSuccess());
  }

  Future<void> requestOTP(String email, {bool isResend = false}) async {
    emit(AuthLoading());
    final result = await requestOTPUseCase(email: email);
    _handleFoldResult(result, isResend ? OTPResent() : OTPSent());
  }

  Future<void> verifyOTP(String email, String code) async {
    emit(AuthLoading());
    final result = await verifyOTPUseCase(email: email, code: code);
    _handleFoldResult(result, OTPVerified());
  }

  Future<void> resetPassword(String email, String password) async {
    emit(AuthLoading());
    final result = await resetPasswordUseCase(email: email, password: password);
    _handleFoldResult(result, PasswordResetSuccess());
  }

  Future<void> changePasswordFirstTime({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(AuthLoading());
    // الوصول للمستودع مباشرة عبر UseCase (إذا كان الـ Repository متاحاً كـ Public)
    final result = await loginUseCase.authRepository.changePasswordFirstTime(
      email: email,
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    _handleFoldResult(result, PasswordResetSuccess());
  }
}
