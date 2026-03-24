import 'package:car_fix_app/core/enums/message_type.dart';
import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/utils/show_dialog.dart';
import 'package:car_fix_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:car_fix_app/features/auth/presentation/widgets/user_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/entity/user_info.dart';
import '../widgets/auth_text_field.dart';

class AddUserPage extends StatefulWidget {
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  UserRole? _selectedUser;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // استخدام النسق المطلوب
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(title: Text(l10n.addUserAppBarTitle), centerTitle: true),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthEventSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.userCreatedSuccessfully),
                backgroundColor: Colors.green,
              ),
            );
          }

          if (state is AuthFailure) {
            showMessageDialog(
              context,
              message: FailureMessage.mapFailureToMessage(state.failure, l10n),
              type: MessageType.failure,
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              _buildBody(context),
              if (state is AuthLoading)
                Container(
                  color: Colors.black.withValues(alpha: 0.2),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: Card(
            elevation: 8,
            shadowColor: theme.colorScheme.primary.withValues(alpha: 0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.createNewUserTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 30),

                  AuthTextField(
                    labelText: l10n.firstNameLabel,
                    hintText: l10n.firstNameHint,
                    controller: _firstNameController,
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 20),

                  AuthTextField(
                    labelText: l10n.lastNameLabel,
                    hintText: l10n.lastNameHint,
                    controller: _lastNameController,
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 20),

                  AuthTextField(
                    labelText: l10n.emailAddressLabel,
                    hintText: l10n.emailAddressHint,
                    controller: _emailController,
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 20),

                  UserRoleDropdown(
                    value: _selectedUser,
                    onChanged: (value) {
                      setState(() {
                        _selectedUser = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  AuthTextField(
                    labelText: l10n.passwordLabel,
                    hintText: l10n
                        .passwordHint, // تم استبدال النقاط الثابتة بالمفتاح المناسب
                    controller: _passwordController,
                    prefixIcon: Icons.lock_outline,
                    obscureText: true, // تم تفعيل حجب النص لزيادة الأمان
                  ),
                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        if (_firstNameController.text.trim().isEmpty ||
                            _lastNameController.text.trim().isEmpty ||
                            _emailController.text.trim().isEmpty ||
                            _passwordController.text.trim().isEmpty ||
                            _selectedUser == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.fillAllFieldsError),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        context.read<AuthCubit>().register(
                          User(
                            email: _emailController.text.trim(),
                            firstName: _firstNameController.text.trim(),
                            lastName: _lastNameController.text.trim(),
                            password: _passwordController.text.trim(),
                            role: _selectedUser!,
                          ),
                        );
                      },
                      child: Text(
                        l10n.createUserButton,
                        style: const TextStyle(
                          color: Colors
                              .white, // أضفت اللون الأبيض للنص ليظهر بوضوح على زر الأساسي
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
