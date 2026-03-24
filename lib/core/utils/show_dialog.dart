import 'package:flutter/material.dart';

import '../enums/message_type.dart';
import '../widgets/dialog_message.dart';

void showMessageDialog(
  BuildContext context, {
  required String message,
  required MessageType type,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => MessageDialog(message: message, type: type),
  );
}
