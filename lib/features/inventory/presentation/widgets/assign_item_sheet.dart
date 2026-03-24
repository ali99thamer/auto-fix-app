import 'package:car_fix_app/features/inventory/domain/entities/item_entity.dart';
import 'package:car_fix_app/features/inventory/domain/entities/serviceinventory_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/message_type.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/widgets/dialog_message.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../services/presentation/cubit/service_cubit.dart';
import '../cubit/item_cubit.dart';

class AssignItemBottomSheet extends StatefulWidget {
  final ItemEntity item;
  const AssignItemBottomSheet({super.key, required this.item});

  @override
  State<AssignItemBottomSheet> createState() => _AssignItemBottomSheetState();
}

class _AssignItemBottomSheetState extends State<AssignItemBottomSheet> {
  String? selectedServiceName;
  final TextEditingController _quantityController = TextEditingController(
    text: "1",
  );

  @override
  void initState() {
    super.initState();
    context.read<ServiceCubit>().getAllServices(fetchAll: true);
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
            message:
                state.successMessage ?? l10n.itemAssignedSuccess, // مفتاح جديد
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
              l10n.assignItemToServiceTitle, // مفتاح جديد: ربط عنصر بالخدمة
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            BlocBuilder<ServiceCubit, ServiceState>(
              builder: (context, state) {
                if (state is ServiceLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ServicesLoaded) {
                  return DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText:
                          l10n.selectServiceLabel, // مفتاح جديد: اختر الخدمة
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: state.services.map((service) {
                      return DropdownMenuItem(
                        value: service.name,
                        child: Text(service.name),
                      );
                    }).toList(),
                    onChanged: (val) =>
                        setState(() => selectedServiceName = val),
                  );
                } else {
                  return Text(l10n.failedToLoadServices); // مفتاح جديد
                }
              },
            ),

            const SizedBox(height: 16),
            TextField(
              controller: _quantityController,
              decoration: InputDecoration(
                labelText:
                    l10n.defaultQuantityLabel, // مفتاح جديد: الكمية الافتراضية
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),

            BlocBuilder<ItemCubit, ItemState>(
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed:
                        (selectedServiceName == null ||
                            state.status == ItemStatus.loading)
                        ? null
                        : () {
                            final assignment = ServiceInventoryEntity(
                              inventoryId: widget.item.id,
                              serviceName: selectedServiceName,
                              quantity:
                                  int.tryParse(_quantityController.text) ?? 1,
                            );
                            context.read<ItemCubit>().assignItemToService(
                              assignment,
                            );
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
                            l10n.confirmAssignmentButton, // مفتاح جديد: تأكيد الربط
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
