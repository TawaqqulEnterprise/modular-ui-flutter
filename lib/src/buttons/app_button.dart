import 'package:flutter/material.dart';
import '../responsive/app_responsive.dart';

class AppButton extends StatelessWidget {
  final double? width;
  final double? height;
  final double? fontSize;
  final BorderRadius? borderRadius;
  final EdgeInsets? padding;
  final AppButtonSize size;
  final bool enabled;
  final String? text;
  final Color? buttonColor;
  final Color? disabledButtonColor;
  final Color? borderColor;
  final Color? textColor;
  final Widget? child;
  final Alignment? alignment;
  final VoidCallback? onTap;
  final Widget? preIcon;
  final Widget? postIcon;
  final Widget? textWidget;

  const AppButton({
    super.key,
    this.width,
    this.height,
    this.fontSize,
    this.borderRadius,
    this.padding,
    this.size = AppButtonSize.md,
    this.enabled = true,
    this.buttonColor,
    this.disabledButtonColor,
    this.borderColor,
    this.textColor,
    this.child,
    this.alignment = Alignment.center,
    this.text,
    this.onTap,
    this.preIcon,
    this.postIcon,
    this.textWidget,
  });

  @override
  Widget build(BuildContext context) {
    final metrics = context.btn.forSize(size);
    final effectiveRadius =
        borderRadius ?? BorderRadius.circular(metrics.borderRadius);
    final effectivePadding = padding ?? metrics.padding;
    final effectiveHeight = height ?? metrics.height;
    final effectiveFontSize = fontSize ?? metrics.fontSize;

    return Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: Material(
        borderRadius: effectiveRadius,
        child: InkWell(
          onTap: enabled ? onTap : null,
          splashFactory: InkRipple.splashFactory,
          borderRadius: effectiveRadius,
          child: Ink(
            width: width,
            height: effectiveHeight,
            padding: effectivePadding,
            decoration: BoxDecoration(
              color: enabled
                  ? buttonColor ?? Theme.of(context).colorScheme.primary
                  : disabledButtonColor ?? Theme.of(context).colorScheme.surfaceDim,
              borderRadius: effectiveRadius,
              border: Border.all(
                width: 1,
                color: enabled
                    ? borderColor ?? buttonColor ?? Theme.of(context).colorScheme.primary
                    : disabledButtonColor ?? Theme.of(context).colorScheme.surfaceDim,
              ),
            ),
            child: alignment != null
                ? Align(
                    alignment: alignment!,
                    child: _ButtonChild(
                      text: text,
                      fontSize: effectiveFontSize,
                      enabled: enabled,
                      textColor: textColor,
                      child: child,
                      preIcon: preIcon,
                      postIcon: postIcon,
                      textWidget: textWidget,
                    ),
                  )
                : _ButtonChild(
                    text: text,
                    fontSize: effectiveFontSize,
                    enabled: enabled,
                    textColor: textColor,
                    child: child,
                    preIcon: preIcon,
                    postIcon: postIcon,
                    textWidget: textWidget,
                  ),
          ),
        ),
      ),
    );
  }
}

class _ButtonChild extends StatelessWidget {
  final Widget? child;
  final String? text;
  final double? fontSize;
  final bool enabled;
  final Color? textColor;
  final Widget? preIcon;
  final Widget? postIcon;
  final Widget? textWidget;

  const _ButtonChild({
    required this.child,
    required this.text,
    required this.fontSize,
    required this.enabled,
    required this.textColor,
    this.preIcon,
    this.postIcon,
    this.textWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (child != null) {
      return child!;
    }

    final hasText = text != null && text!.isNotEmpty;
    final hasTextWidget = textWidget != null;

    Widget buildMainText() {
      final defaultText = Text(
        text ?? '',
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: fontSize,
          color: enabled
              ? textColor ?? Theme.of(context).colorScheme.onPrimary
              : Theme.of(context).colorScheme.outline,
        ),
      );

      if (hasText && hasTextWidget) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            textWidget!,
            const SizedBox(width: 8),
            defaultText,
          ],
        );
      } else if (hasTextWidget) {
        return textWidget!;
      } else {
        return defaultText;
      }
    }

    if (preIcon != null || postIcon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (preIcon != null) ...[
            preIcon!,
            if (hasText || hasTextWidget) const SizedBox(width: 8),
          ],
          if (hasText || hasTextWidget) buildMainText(),
          if (postIcon != null) ...[
            if (hasText || hasTextWidget) const SizedBox(width: 8),
            postIcon!,
          ],
        ],
      );
    }

    return buildMainText();
  }
}
