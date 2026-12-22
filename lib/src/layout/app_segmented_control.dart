import 'package:flutter/material.dart';
import '../responsive/app_responsive.dart';
import '../theme/app_tokens.dart';

class AppSegmentItem<T> {
  final T value;
  final String label;
  final IconData? icon;
  final String? badge;

  const AppSegmentItem({
    required this.value,
    required this.label,
    this.icon,
    this.badge,
  });
}

/// Prototype `.seg` / `.seg2` / `.vseg` / `.ktabs` pill segmented toggle.
class AppSegmentedControl<T> extends StatelessWidget {
  final List<AppSegmentItem<T>> items;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final double height;

  /// When true, selected segment uses dark navy `#0F2B3A` + white text (`.seg` / `.seg2`).
  /// When false, selected segment uses white card + shadow (`.vseg` / `.ktabs` / `.mseg`).
  final bool darkActive;

  final double? fontSize;

  const AppSegmentedControl({
    super.key,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.height = 44,
    this.darkActive = true,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTokens.canvasAlt,
        borderRadius: BorderRadius.circular(AppTokens.radiusControl),
      ),
      child: Row(
        children: items.map((item) {
          final selected = item.value == selectedValue;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(item.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                height: height - 8,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: selected
                      ? (darkActive ? AppTokens.navy : Colors.white)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: selected && !darkActive
                      ? [
                          BoxShadow(
                            color: AppTokens.navy.withValues(alpha: 0.12),
                            blurRadius: 3,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (item.icon != null) ...[
                      Icon(
                        item.icon,
                        size: context.iconScale.sm,
                        color: selected
                            ? (darkActive ? Colors.white : AppTokens.ink)
                            : AppTokens.mutedAlt,
                      ),
                      if (item.label.isNotEmpty) const SizedBox(width: 6),
                    ],
                    if (item.label.isNotEmpty)
                      Flexible(
                        child: Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: fontSize ?? context.fs.sm,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? (darkActive ? Colors.white : AppTokens.ink)
                                : AppTokens.mutedAlt,
                          ),
                        ),
                      ),
                    if (item.badge != null && item.badge!.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Container(
                        constraints: const BoxConstraints(minWidth: 20),
                        height: 20,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                          color: selected
                              ? accent
                              : AppTokens.border,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusPill),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          item.badge!,
                          style: TextStyle(
                            fontSize: context.fs.xs,
                            fontWeight: FontWeight.w700,
                            color: selected ? Colors.white : AppTokens.muted,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
