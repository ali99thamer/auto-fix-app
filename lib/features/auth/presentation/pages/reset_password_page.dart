import 'package:car_fix_app/core/enums/message_type.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/utils/show_dialog.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/features/auth/presentation/pages/login_page.dart';
import 'package:car_fix_app/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:car_fix_app/features/auth/presentation/widgets/top_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';

class ResetPasswordPage extends StatefulWidget {
  final String email;
  const ResetPasswordPage({super.key, required this.email});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // تعريف المترجم باستخدام النسق المطلوب
    final l10n = AppLocalizations.of(context)!;

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          showMessageDialog(
            context,
            message: FailureMessage.mapFailureToMessage(state.failure, l10n),
            type: MessageType.failure,
          );
        } else if (state is PasswordResetSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              // يفضل إضافة مفتاح "passwordResetSuccess" لملفات الترجمة
              content: Text(l10n.operationSuccessful),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
            (route) => false,
          );
        }
      },
      builder: (context, state) {
        return LoadingOverlay(
          isLoading: state is AuthLoading,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const TopBanner(),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            // تم استخدام "forgotPasswordTitle" أو يمكنك إضافة "resetPasswordTitle"
                            l10n.forgotPasswordTitle,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            // تم استخدام "forgotPasswordSubtitle" أو يمكنك إضافة "resetPasswordSubtitle"
                            l10n.forgotPasswordSubtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 40),
                          AuthTextField(
                            controller: _passwordController,
                            labelText: l10n.passwordLabel,
                            hintText: l10n.passwordHint,
                            prefixIcon: Icons.lock_outline,
                            obscureText: !_isPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordVisible
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: const Color(0xFF64748B),
                              ),
                              onPressed: () => setState(
                                () => _isPasswordVisible = !_isPasswordVisible,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return l10n.passwordRequiredError;
                              }
                              // هنا يمكنك إضافة مفتاح للتحقق من طول كلمة المرور
                              if (value.length < 6) {
                                return "Password too short";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),
                          AuthTextField(
                            controller: _confirmPasswordController,
                            labelText: l10n
                                .passwordLabel, // "تأكيد كلمة المرور" يفضل إضافة مفتاح خاص
                            hintText: l10n.passwordHint,
                            prefixIcon: Icons.lock_outline,
                            obscureText: !_isConfirmPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isConfirmPasswordVisible
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: const Color(0xFF64748B),
                              ),
                              onPressed: () => setState(
                                () => _isConfirmPasswordVisible =
                                    !_isConfirmPasswordVisible,
                              ),
                            ),
                            validator: (value) {
                              if (value != _passwordController.text) {
                                // يفضل إضافة مفتاح "passwordsDoNotMatch"
                                return "Passwords do not match";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthCubit>().resetPassword(
                                    widget.email,
                                    _passwordController.text,
                                  );
                                }
                              },
                              // تم استخدام "updateUserButton" كمثال أو أضف "updatePasswordButton"
                              child: Text(l10n.updateUserButton),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
