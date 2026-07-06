import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../buttons/app_button.dart';
import 'app_progress_indicator.dart';

class ModularUI {
  static GlobalKey<NavigatorState>? navigatorKey;
}

class AppDialog {
  static Future<dynamic> show({
    BuildContext? context,
    String? title,
    Widget? child,
    String? text,
    EdgeInsets? padding,
    String? leftButtonText,
    String? rightButtonText,
    Function(BuildContext)? onTapLeftButton,
    Function(BuildContext)? onTapRightButton,
    bool? dismissible,
    bool? showButtons,
    bool? enableRightButton,
    bool? enableLeftButton,
    Color? leftButtonColor,
    Color? leftButtonTextColor,
    Color? leftButtonBorderColor,
    Color? rightButtonColor,
    Color? rightButtonTextColor,
    Color? rightButtonBorderColor,
    double? elevation,
    double borderRadius = 8.0,
    double dialogSpacing = 12.0,
  }) async {
    final effectiveContext = context ?? ModularUI.navigatorKey?.currentContext;
    if (effectiveContext == null) throw Exception('No BuildContext or Global NavigatorKey available for dialog');

    return await showDialog(
      context: effectiveContext,
      barrierDismissible: dismissible ?? true,
      builder: (ctx) {
        return PopScope(
          canPop: dismissible ?? true,
          child: AppDialogWidget(
            title: title,
            text: text,
            padding: padding,
            rightButtonText: rightButtonText,
            leftButtonText: leftButtonText,
            onTapLeftButton: onTapLeftButton,
            onTapRightButton: onTapRightButton,
            dismissible: dismissible ?? true,
            enableRightButton: enableRightButton ?? true,
            enableLeftButton: enableLeftButton ?? true,
            elevation: elevation,
            leftButtonColor: leftButtonColor,
            leftButtonTextColor: leftButtonTextColor,
            leftButtonBorderColor: leftButtonBorderColor,
            rightButtonColor: rightButtonColor,
            rightButtonTextColor: rightButtonTextColor,
            rightButtonBorderColor: rightButtonBorderColor,
            borderRadius: borderRadius,
            dialogSpacing: dialogSpacing,
            child: child,
          ),
        );
      },
    );
  }

  static Future<void> showError({
    BuildContext? context,
    String? title,
    String? message,
    String? error,
    String buttonText = 'Close',
    Function(BuildContext)? onTapButton,
    double borderRadius = 8.0,
    double dialogSpacing = 12.0,
  }) async {
    final effectiveContext = context ?? ModularUI.navigatorKey?.currentContext;
    if (effectiveContext == null) throw Exception('No BuildContext or Global NavigatorKey available for dialog');

    return await showDialog(
      context: effectiveContext,
      barrierDismissible: false,
      builder: (ctx) {
        return PopScope(
          canPop: false,
          child: AppDialogWidget(
            title: title ?? 'Oops!',
            leftButtonText: buttonText,
            onTapLeftButton: onTapButton,
            borderRadius: borderRadius,
            dialogSpacing: dialogSpacing,
            child: Column(
              children: [
                Text(
                  message ?? 'Something went wrong, please contact your system administrator or try restart the app',
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyMedium,
                ),
                if (error != null)
                  Padding(
                    padding: EdgeInsets.only(top: dialogSpacing),
                    child: Text(
                      error.toString().length > 200 ? error.toString().substring(0, 200) : error.toString(),
                      textAlign: TextAlign.center,
                      style: Theme.of(ctx).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(ctx).colorScheme.outlineVariant,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<T> showProgress<T>(
    Future<T> Function() process, {
    BuildContext? context,
    bool dismissible = false,
  }) async {
    final effectiveContext = context ?? ModularUI.navigatorKey?.currentContext;
    if (effectiveContext == null) throw Exception('No BuildContext or Global NavigatorKey available for dialog');

    showDialog(
      context: effectiveContext,
      barrierDismissible: kDebugMode ? true : dismissible,
      builder: (dialogContext) {
        return PopScope(
          canPop: kDebugMode ? true : dismissible,
          child: const AppDialogWidget(
            dismissible: false,
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: AppProgressIndicator(),
          ),
        );
      },
    );

    try {
      final result = await process();
      _closeDialog(effectiveContext);
      return result;
    } catch (e) {
      _closeDialog(effectiveContext);
      rethrow;
    }
  }

  static void _closeDialog(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }
}

class AppDialogWidget extends StatelessWidget {
  final String? title;
  final Widget? child;
  final String? text;
  final EdgeInsets? padding;
  final String? leftButtonText;
  final String? rightButtonText;
  final bool dismissible;
  final bool enableRightButton;
  final bool enableLeftButton;
  final double? elevation;
  final Color? backgroundColor;
  final Color? leftButtonColor;
  final Color? leftButtonTextColor;
  final Color? leftButtonBorderColor;
  final Color? rightButtonColor;
  final Color? rightButtonTextColor;
  final Color? rightButtonBorderColor;
  final double borderRadius;
  final double dialogSpacing;
  final Function(BuildContext)? onTapLeftButton;
  final Function(BuildContext)? onTapRightButton;

  const AppDialogWidget({
    super.key,
    this.title,
    this.child,
    this.text,
    this.padding,
    this.rightButtonText,
    this.leftButtonText,
    this.onTapLeftButton,
    this.onTapRightButton,
    this.dismissible = true,
    this.enableRightButton = true,
    this.enableLeftButton = true,
    this.elevation,
    this.backgroundColor,
    this.leftButtonColor,
    this.leftButtonTextColor,
    this.leftButtonBorderColor,
    this.rightButtonColor,
    this.rightButtonTextColor,
    this.rightButtonBorderColor,
    this.borderRadius = 8.0,
    this.dialogSpacing = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: dismissible,
      child: Dialog(
        elevation: elevation,
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 512),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _DialogTitle(title: title, paddingValue: dialogSpacing),
                _DialogBody(
                  text: text,
                  padding: padding,
                  paddingValue: dialogSpacing,
                  child: child,
                ),
                _DialogButtons(
                  leftButtonText: leftButtonText,
                  rightButtonText: rightButtonText,
                  enableLeftButton: enableLeftButton,
                  enableRightButton: enableRightButton,
                  leftButtonColor: leftButtonColor,
                  leftButtonTextColor: leftButtonTextColor,
                  leftButtonBorderColor: leftButtonBorderColor,
                  rightButtonColor: rightButtonColor,
                  rightButtonTextColor: rightButtonTextColor,
                  rightButtonBorderColor: rightButtonBorderColor,
                  borderRadius: borderRadius,
                  paddingValue: dialogSpacing,
                  onTapLeftButton: onTapLeftButton,
                  onTapRightButton: onTapRightButton,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DialogTitle extends StatelessWidget {
  final String? title;
  final double paddingValue;

  const _DialogTitle({required this.title, required this.paddingValue});

  @override
  Widget build(BuildContext context) {
    return title != null
        ? Padding(
            padding: EdgeInsets.fromLTRB(
              paddingValue,
              paddingValue * 1.5,
              paddingValue,
              paddingValue / 2,
            ),
            child: Text(
              title!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          )
        : const SizedBox.shrink();
  }
}

class _DialogBody extends StatelessWidget {
  final String? text;
  final Widget? child;
  final EdgeInsets? padding;
  final double paddingValue;

  const _DialogBody({
    required this.text,
    required this.child,
    required this.padding,
    required this.paddingValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.all(paddingValue),
      child: text != null
          ? Text(
              text!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            )
          : child ?? const SizedBox.shrink(),
    );
  }
}

class _DialogButtons extends StatelessWidget {
  final String? leftButtonText;
  final String? rightButtonText;
  final bool enableLeftButton;
  final bool enableRightButton;
  final Color? leftButtonColor;
  final Color? leftButtonTextColor;
  final Color? leftButtonBorderColor;
  final Color? rightButtonColor;
  final Color? rightButtonTextColor;
  final Color? rightButtonBorderColor;
  final double borderRadius;
  final double paddingValue;
  final Function(BuildContext)? onTapLeftButton;
  final Function(BuildContext)? onTapRightButton;

  const _DialogButtons({
    required this.leftButtonText,
    required this.rightButtonText,
    required this.enableLeftButton,
    required this.enableRightButton,
    required this.leftButtonColor,
    required this.leftButtonTextColor,
    required this.leftButtonBorderColor,
    required this.rightButtonColor,
    required this.rightButtonTextColor,
    required this.rightButtonBorderColor,
    required this.borderRadius,
    required this.paddingValue,
    required this.onTapLeftButton,
    required this.onTapRightButton,
  });

  @override
  Widget build(BuildContext context) {
    return leftButtonText == null && rightButtonText == null
        ? const SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.all(paddingValue),
            child: Row(
              children: <Widget>[
                leftButtonText != null
                    ? Expanded(
                        child: AppButton(
                          text: leftButtonText!,
                          borderRadius: BorderRadius.circular(borderRadius),
                          buttonColor: leftButtonColor ?? Theme.of(context).colorScheme.surface,
                          borderColor:
                              leftButtonBorderColor ?? leftButtonTextColor ?? Theme.of(context).colorScheme.primary,
                          textColor: leftButtonTextColor ?? Theme.of(context).colorScheme.primary,
                          onTap: () async {
                            if (enableLeftButton) {
                              if (onTapLeftButton != null) {
                                onTapLeftButton!(context);
                              } else {
                                Navigator.of(context).pop();
                              }
                            }
                          },
                        ),
                      )
                    : const SizedBox.shrink(),
                leftButtonText != null && rightButtonText != null
                    ? SizedBox(width: paddingValue / 2)
                    : const SizedBox.shrink(),
                rightButtonText != null
                    ? Expanded(
                        child: AppButton(
                          text: rightButtonText!,
                          borderRadius: BorderRadius.circular(borderRadius),
                          buttonColor: rightButtonColor,
                          borderColor:
                              rightButtonBorderColor ?? rightButtonTextColor ?? Theme.of(context).colorScheme.primary,
                          textColor: rightButtonTextColor,
                          onTap: () async {
                            if (enableRightButton) {
                              if (onTapRightButton != null) {
                                onTapRightButton!(context);
                              } else {
                                Navigator.of(context).pop();
                              }
                            }
                          },
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          );
  }
}
