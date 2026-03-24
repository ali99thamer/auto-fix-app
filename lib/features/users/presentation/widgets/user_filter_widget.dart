import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/user_role.dart';
import '../cubit/user_cubit.dart';

class ScrollableRoleFilter extends StatefulWidget {
  const ScrollableRoleFilter({super.key});

  @override
  _ScrollableRoleFilterState createState() => _ScrollableRoleFilterState();
}

class _ScrollableRoleFilterState extends State<ScrollableRoleFilter> {
  // Use your Enum for state management
  UserRole _selectedRole = UserRole.all;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(
              0xFFE9EEF5,
            ), // The grey background from your image
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: UserRole.values.map((role) {
              return _buildRoleButton(context, role);
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(BuildContext context, UserRole role) {
    final bool isSelected = _selectedRole == role;

    return GestureDetector(
      onTap: () => setState(() {
        context.read<UserCubit>().filterUsersByRole(role);
        _selectedRole = role;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : Colors.transparent, // Sliding thumb effect
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  const BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          // Using your enum logic: capitalize the first letter for UI
          role.name[0].toUpperCase() + role.name.substring(1),
          style: TextStyle(
            color: isSelected
                ? const Color(0xFF0052CC)
                : const Color(0xFF6B778C),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
