import 'package:flutter/material.dart';
import '../responsive/app_responsive.dart';
import '../theme/app_tokens.dart';

/// Semantic status pill (`.apill`, `.ost`, `.pst`) with optional indicator dot.
class AppStatusPill extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final bool showDot;
  final Color? dotColor;
  final IconData? icon;
  final double? height;

  const AppStatusPill({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
    this.showDot = false,
    this.dotColor,
    this.icon,
    this.height = 28,
  });

  factory AppStatusPill.success(String label,
          {bool showDot = true, IconData? icon}) =>
      AppStatusPill(
        label: label,
        backgroundColor: AppTokens.greenBg,
        textColor: AppTokens.greenText,
        borderColor: AppTokens.green.withValues(alpha: 0.3),
        showDot: showDot,
        dotColor: AppTokens.green,
        icon: icon,
      );

  factory AppStatusPill.warning(String label,
          {bool showDot = true, IconData? icon}) =>
      AppStatusPill(
        label: label,
        backgroundColor: AppTokens.amberBg,
        textColor: AppTokens.amberText,
        borderColor: AppTokens.amber.withValues(alpha: 0.4),
        showDot: showDot,
        dotColor: AppTokens.amber,
        icon: icon,
      );

  factory AppStatusPill.danger(String label,
          {bool showDot = true, IconData? icon}) =>
      AppStatusPill(
        label: label,
        backgroundColor: AppTokens.roseBg,
        textColor: AppTokens.roseText,
        borderColor: AppTokens.rose.withValues(alpha: 0.35),
        showDot: showDot,
        dotColor: AppTokens.rose,
        icon: icon,
      );

  factory AppStatusPill.info(String label,
          {bool showDot = false, IconData? icon}) =>
      AppStatusPill(
        label: label,
        backgroundColor: AppTokens.blueBg,
        textColor: AppTokens.blueText,
        borderColor: AppTokens.blue.withValues(alpha: 0.3),
        showDot: showDot,
        dotColor: AppTokens.blue,
        icon: icon,
      );

  factory AppStatusPill.neutral(String label,
          {bool showDot = false, IconData? icon}) =>
      AppStatusPill(
        label: label,
        backgroundColor: AppTokens.canvasAlt,
        textColor: AppTokens.mutedAlt,
        borderColor: AppTokens.border,
        showDot: showDot,
        dotColor: AppTokens.mutedAlt,
        icon: icon,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: textColor),
            const SizedBox(width: 5),
          ] else if (showDot) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor ?? textColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: context.fs.xs,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact inline switch-pill (`.apill` with mini toggle track, e.g. Activated / Deactivated).
class AppSwitchPill extends StatelessWidget {
  final bool value;
  final String activeLabel;
  final String inactiveLabel;
  final VoidCallback? onTap;

  const AppSwitchPill({
    super.key,
    required this.value,
    required this.activeLabel,
    required this.inactiveLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = value
        ? AppTokens.green.withValues(alpha: 0.14)
        : const Color(0xFFF1F3F6);
    final border = value
        ? AppTokens.green.withValues(alpha: 0.3)
        : AppTokens.border;
    final fg = value ? AppTokens.greenText : AppTokens.mutedAlt;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
        child: Container(
          height: 26,
          padding: const EdgeInsets.fromLTRB(6, 0, 10, 0),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(AppTokens.radiusPill),
            border: Border.all(color: border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 26,
                height: 14,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: value ? AppTokens.green : const Color(0xFFB8C2CE),
                  borderRadius: BorderRadius.circular(AppTokens.radiusPill),
                ),
                alignment:
                    value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                value ? activeLabel : inactiveLabel,
                style: TextStyle(
                  fontSize: context.fs.xs,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
