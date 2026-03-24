import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart'; // تأكد من صحة المسار

class UserRoleDropdown extends StatelessWidget {
  final UserRole? value;
  final ValueChanged<UserRole?> onChanged;

  const UserRoleDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.roleLabel, // مفتاح جديد: Role
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<UserRole>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            hintText: l10n.selectRoleHint, // مفتاح جديد: Select role
            filled: true,
            fillColor: theme.colorScheme.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: theme.colorScheme.outline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: theme.colorScheme.primary,
                width: 2,
              ),
            ),
          ),
          items: UserRole.values
              .where((role) => role != UserRole.all)
              .map(
                (role) => DropdownMenuItem(
                  value: role,
                  child: Text(_translateRole(role, l10n)), // ترجمة اسم الصلاحية
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  String _translateRole(UserRole role, AppLocalizations l10n) {
    switch (role) {
      case UserRole.admin:
        return l10n.roleAdmin;
      case UserRole.engineer:
        return l10n.roleEngineer;
      case UserRole.technician:
        return l10n.roleTechnician;
      case UserRole.customer:
        return l10n.roleCustomer;
      case UserRole.manager:
        return l10n.roleManager;
      case UserRole.all:
        return l10n.allCategory;
    }
  }
}
