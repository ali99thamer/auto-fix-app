import 'package:car_fix_app/features/inventory/domain/entities/item_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart'; // تأكد من المسار
import '../cubit/item_cubit.dart';

class AddItemFormWidget extends StatefulWidget {
  const AddItemFormWidget({super.key});

  @override
  State<AddItemFormWidget> createState() => _AddItemFormWidgetState();
}

class _AddItemFormWidgetState extends State<AddItemFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();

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

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel(l10n.itemNameLabel), // اسم العنصر
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: l10n.itemNameHint, // مثلاً: زيت محرك 5W-30
            ),
            validator: (value) => (value == null || value.isEmpty)
                ? l10n.itemNameRequiredError
                : null,
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel(l10n.priceLabel), // السعر (IQD)
                    TextFormField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(hintText: "0.00"),
                      validator: (value) => (value == null || value.isEmpty)
                          ? l10n.priceRequiredError
                          : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel(l10n.quantityLabel), // الكمية
                    TextFormField(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(hintText: "1"),
                      validator: (value) => (value == null || value.isEmpty)
                          ? l10n.quantityRequiredError
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),

          // زر الحفظ بتنسيق الـ Theme
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                context.read<ItemCubit>().addItem(
                  ItemEntity(
                    name: _nameController.text.trim(),
                    price: double.tryParse(_priceController.text.trim()) ?? 0.0,
                    quantity:
                        int.tryParse(_quantityController.text.trim()) ?? 0,
                  ),
                );
              }
            },
            child: Text(l10n.saveItemButton), // حفظ العنصر
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: const Color(0xFF0F172A),
        ),
      ),
    );
  }
}
