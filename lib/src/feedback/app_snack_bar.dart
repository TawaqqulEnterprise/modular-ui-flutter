import 'package:flutter/material.dart';
import 'app_dialog.dart'; // To use ModularUI.navigatorKey

class AppSnackBar {
  static void show(String message, {BuildContext? context}) {
    final (messenger, theme) = _getMessengerAndTheme(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: theme.colorScheme.tertiary,
      ),
    );
  }

  static void showError(String errorMessage, {BuildContext? context}) {
    final (messenger, theme) = _getMessengerAndTheme(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(errorMessage),
        backgroundColor: theme.colorScheme.error,
      ),
    );
  }

  static (ScaffoldMessengerState, ThemeData) _getMessengerAndTheme(BuildContext? context) {
    final effectiveContext = context ?? ModularUI.navigatorKey?.currentContext;
    if (effectiveContext == null) throw Exception('No BuildContext or Global NavigatorKey available for snack bar');

    final theme = Theme.of(effectiveContext);
    final messenger = ScaffoldMessenger.of(effectiveContext);

    return (messenger, theme);
  }
}
