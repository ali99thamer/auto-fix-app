import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/item_entity.dart';
import '../cubit/item_cubit.dart';
import 'item_card_widget.dart';

class ItemListWidget extends StatelessWidget {
  final List<ItemEntity> items;

  const ItemListWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = items[index];

        return Dismissible(
          key: Key(item.id ?? index.toString()),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) {
            context.read<ItemCubit>().deleteItem(item.id!);
          },
          // خلفية الحذف (جهة اليسار في RTL)
          background: Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.redAccent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.delete_outline,
              color: Colors.white,
              size: 30,
            ),
          ),
          // خلفية السحب (جهة اليمين في RTL)
          secondaryBackground: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.redAccent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.delete_sweep,
              color: Colors.white,
              size: 30,
            ),
          ),
          confirmDismiss: (direction) async {
            return await showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text(l10n.confirmDeletionTitle), // تأكيد الحذف
                  content: Text(
                    l10n.confirmDeletionContent(
                      item.name ?? "",
                    ), // هل أنت متأكد من حذف...
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: Text(l10n.cancelButton), // إلغاء
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: Text(
                        l10n.deleteButton, // حذف
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                );
              },
            );
          },
          child: ItemCardWidget(item: item),
        );
      },
    );
  }
}
