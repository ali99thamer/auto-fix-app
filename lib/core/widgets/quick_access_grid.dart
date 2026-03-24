import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final actions = [
      {
        'label': l10n.historyAction,
        'icon': Icons.history,
        'color': Colors.orange,
      },
      {
        'label': l10n.invoicesAction,
        'icon': Icons.description_outlined,
        'color': Colors.blue,
      },
      {
        'label': l10n.chatAction,
        'icon': Icons.chat_bubble_outline,
        'color': Colors.purple,
      },
      {
        'label': l10n.manualsAction,
        'icon': Icons.build_outlined,
        'color': Colors.teal,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: actions.map((action) {
          return Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  action['icon'] as IconData,
                  color: const Color(0xFF0F172A),
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                action['label'] as String,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
