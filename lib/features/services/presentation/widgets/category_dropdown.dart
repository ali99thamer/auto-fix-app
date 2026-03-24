import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart'; // تأكد من المسار الصحيح

class CategoryDropdown extends StatelessWidget {
  final ServiceType? value;
  final Function(ServiceType?) onChanged;

  const CategoryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.categoryLabel, // مفتاح جديد: التصنيف
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<ServiceType>(
              value: value,
              isExpanded: true,
              hint: Text(l10n.selectCategoryHint), // مفتاح جديد: اختر تصنيفاً
              items: ServiceType.values
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      // ملاحظة: يمكنك ترجمة displayName أيضاً داخل الـ Enum أو هنا
                      child: Text(type.displayName),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
