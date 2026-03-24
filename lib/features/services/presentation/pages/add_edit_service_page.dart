import 'dart:io';

import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart';
import 'package:car_fix_app/core/widgets/text_form_field.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/presentation/cubit/service_cubit.dart';
import 'package:car_fix_app/features/services/presentation/widgets/category_dropdown.dart';
import 'package:car_fix_app/features/services/presentation/widgets/image_picker_widget.dart';
import 'package:flutter/material.dart' hide TextFormField;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/bloc/image_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class AddEditServicePage extends StatelessWidget {
  final Service? service;
  final _formKey = GlobalKey<FormState>();

  // تعريف المتحكمات هنا لضمان ثباتها في الـ Stateless
  late final TextEditingController nameController;
  late final TextEditingController descriptionController;
  late final TextEditingController priceController;
  late final TextEditingController durationController;

  AddEditServicePage({super.key, this.service}) {
    // تهيئة القيم عند إنشاء الكلاس
    nameController = TextEditingController(text: service?.name ?? '');
    descriptionController = TextEditingController(
      text: service?.description ?? '',
    );
    priceController = TextEditingController(
      text: service?.price.toString() ?? '',
    );
    durationController = TextEditingController(
      text: service?.duration.toString() ?? '',
    );
  }

  bool get isEditing => service != null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          // تنظيف الـ Cubit فوراً عند الخروج أو الضغط على Back
          context.read<ImageCubit>().clearImage();
        }
      },
      child: BlocBuilder<ServiceCubit, ServiceState>(
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state is ServiceLoading,
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                title: Text(
                  isEditing ? l10n.editService : l10n.createService,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [
                  if (isEditing)
                    TextButton(
                      onPressed: () => _submit(context, l10n),
                      child: Text(
                        l10n.save,
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                ],
              ),
              body: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text(
                      l10n.serviceImage,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),

                    /// IMAGE
                    BlocBuilder<ImageCubit, ImageState>(
                      builder: (context, state) {
                        File? file;
                        if (state is ImageSuccess) {
                          file = state.file;
                        }
                        return ImagePickerWidget(
                          imageFile: file,
                          imageUrl: service?.image,
                          onImageSelected: (selectedFile) {
                            context.read<ImageCubit>().uploadImage(
                              selectedFile,
                            );
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 24),
                    MyTextFormField(
                      label: l10n.serviceNameLabel,
                      controller: nameController,
                      validator: (val) =>
                          val!.isEmpty ? l10n.requiredField : null,
                      hintText: l10n.serviceNameHint,
                    ),
                    const SizedBox(height: 20),
                    MyTextFormField(
                      label: l10n.descriptionLabel,
                      controller: descriptionController,
                      maxLines: 3,
                      validator: (val) =>
                          val!.isEmpty ? l10n.requiredField : null,
                      hintText: l10n.descriptionHint,
                    ),
                    const SizedBox(height: 20),

                    /// CATEGORY
                    BlocBuilder<ServiceFormCubit, ServiceType?>(
                      builder: (context, selectedCategory) {
                        return CategoryDropdown(
                          value: selectedCategory,
                          onChanged: (val) {
                            context.read<ServiceFormCubit>().changeCategory(
                              val,
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: MyTextFormField(
                            label: l10n.durationLabel,
                            controller: durationController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.access_time),
                            hintText: '45',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: MyTextFormField(
                            label: l10n.priceLabel,
                            controller: priceController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.attach_money),
                            hintText: '0.00',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    /// BUTTON
                    isEditing
                        ? OutlinedButton.icon(
                            onPressed: () => _showDeleteDialog(context, l10n),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            label: Text(
                              l10n.deleteService,
                              style: const TextStyle(color: Colors.red),
                            ),
                          )
                        : ElevatedButton(
                            onPressed: () => _submit(context, l10n),
                            child: Text(
                              l10n.saveService,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _submit(BuildContext context, AppLocalizations l10n) {
    if (!_formKey.currentState!.validate()) return;

    final selectedCategory = context.read<ServiceFormCubit>().state;
    final imageState = context.read<ImageCubit>().state;
    File? imageFile;

    if (imageState is ImageSuccess) {
      imageFile = imageState.file;
    }

    final serviceEntity = Service(
      name: nameController.text,
      description: descriptionController.text,
      price: int.tryParse(priceController.text) ?? 0,
      type: selectedCategory ?? ServiceType.MAINTENANCE,
      duration: int.tryParse(durationController.text) ?? 0,
      image: service?.image ?? '',
    );

    if (isEditing) {
      context.read<ServiceCubit>().updateService(
        serviceEntity,
        imagePath: imageFile?.path,
        oldName: service!.name,
      );
    } else {
      context.read<ServiceCubit>().createService(
        serviceEntity,
        imagePath: imageFile?.path,
      );
    }
  }

  void _showDeleteDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteService),
        content: Text(l10n.deleteConfirmationMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              context.read<ServiceCubit>().deleteService(service!.name);
              Navigator.pop(ctx);
            },
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
