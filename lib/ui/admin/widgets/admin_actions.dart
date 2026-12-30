import 'package:flutter/material.dart';

import '../../../domain/models/save_result.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Pide confirmar un cambio antes de hacerlo.
Future<bool> confirmChange(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(AppLocalizations.of(context).cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Guarda un cambio y avisa cómo quedó.
Future<void> saveChange(
  BuildContext context,
  Future<SaveStatus> Function() save, {
  required String savedMessage,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);

  String message;
  try {
    message = switch (await save()) {
      SaveStatus.synced => savedMessage,
      SaveStatus.pending => l10n.savePending,
    };
  } on SaveFailure catch (failure) {
    message = switch (failure) {
      SaveFailure.permissionDenied => l10n.changePermissionDenied,
      SaveFailure.unknown => l10n.changeError,
    };
  }
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
