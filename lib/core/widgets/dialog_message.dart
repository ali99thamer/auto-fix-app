import 'package:flutter/material.dart';

import '../enums/message_type.dart';

class MessageDialog extends StatelessWidget {
  final String message;
  final MessageType type;

  const MessageDialog({super.key, required this.message, required this.type});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // تحديد الخصائص بناءً على النوع
    final Color primaryColor;
    final IconData icon;

    switch (type) {
      case MessageType.success:
        primaryColor = Colors.green;
        icon = Icons.check_circle_rounded;
        break;
      case MessageType.failure:
        primaryColor = theme.colorScheme.error;
        icon = Icons.error_rounded;
        break;
      case MessageType.warning: // النوع الجديد
        primaryColor = Colors.orange.shade700;
        icon = Icons.warning_rounded;
        break;
    }

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: primaryColor, size: 40),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white, // لضمان ظهور النص الأبيض
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
