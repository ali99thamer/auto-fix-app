import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/message_type.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/widgets/dialog_message.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/item_entity.dart';
import '../cubit/item_cubit.dart';

class EditItemBottomSheet extends StatefulWidget {
  final ItemEntity item;
  const EditItemBottomSheet({super.key, required this.item});

  @override
  State<EditItemBottomSheet> createState() => _EditItemBottomSheetState();
}

class _EditItemBottomSheetState extends State<EditItemBottomSheet> {
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _quantityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item.name);
    _priceController = TextEditingController(
      text: widget.item.price?.toStringAsFixed(0),
    );
    _quantityController = TextEditingController(
      text: widget.item.quantity?.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocListener<ItemCubit, ItemState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == ItemStatus.actionSuccess) {
          Navigator.pop(context);
          _showDialog(
            context: context,
            message: state.successMessage ?? l10n.operationSuccessful,
            type: MessageType.success,
          );
          context.read<ItemCubit>().resetStatus();
        } else if (state.status == ItemStatus.error && state.failure != null) {
          _showDialog(
            context: context,
            message: FailureMessage.mapFailureToMessage(state.failure!, l10n),
            type: MessageType.failure,
          );
          context.read<ItemCubit>().resetStatus();
        }
      },
      child: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          top: 20,
          left: 24,
          right: 24,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.editItemTitle, // مفتاح جديد: تعديل بيانات العنصر
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.itemNameLabel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l10n.quantityLabel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l10n.priceLabel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            BlocBuilder<ItemCubit, ItemState>(
              buildWhen: (previous, current) =>
                  previous.status != current.status,
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: state.status == ItemStatus.loading
                        ? null
                        : () {
                            final updatedItem = widget.item.copyWith(
                              name: _nameController.text,
                              price: double.tryParse(_priceController.text),
                              quantity: int.tryParse(_quantityController.text),
                            );
                            context.read<ItemCubit>().updateItem(updatedItem);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F172A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: state.status == ItemStatus.loading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            l10n.saveChangesButton, // مفتاح جديد: حفظ التغييرات
                            style: const TextStyle(color: Colors.white),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDialog({
    required BuildContext context,
    required String message,
    required MessageType type,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => MessageDialog(message: message, type: type),
    );
  }
}
