import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/core/widgets/loading_overlay.dart'; // تأكد من صحة المسار لملف الـ Overlay
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums/message_type.dart';
import '../../../../core/widgets/dialog_message.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/item_cubit.dart';
import '../widgets/add_item_form.dart';

class AddItemPage extends StatelessWidget {
  const AddItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocConsumer<ItemCubit, ItemState>(
      // نستخدم listenWhen لضمان استجابة المستمع فقط عند تغيير الحالة (Status)
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == ItemStatus.actionSuccess) {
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
        }
      },
      // نستخدم buildWhen لتجنب إعادة بناء الـ UI بالكامل إلا عند تغير حالة التحميل
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        // الـ LoadingOverlay هنا يغلف الـ Scaffold بالكامل (بما في ذلك الـ AppBar)
        return LoadingOverlay(
          isLoading: state.status == ItemStatus.loading,
          child: Scaffold(
            appBar: AppBar(
              title: Text(l10n.addItemAppBarTitle),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            body: const SingleChildScrollView(
              padding: EdgeInsets.all(24.0),
              child: AddItemFormWidget(),
            ),
          ),
        );
      },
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
