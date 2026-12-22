import 'package:flutter/material.dart';
import '../responsive/app_breakpoints.dart';
import '../responsive/app_responsive.dart';
import '../theme/app_tokens.dart';

class AppConfigTabItem {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const AppConfigTabItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });
}

/// Prototype `.phead.nt` + optional `.ctabs` quick-switch sub-tabs strip for full-area pages.
class AppPageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget> actions;
  final Widget? trailingLogo;
  final List<AppConfigTabItem>? configTabs;

  const AppPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.actions = const [],
    this.trailingLogo,
    this.configTabs,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final isMobile = AppBreakpoints.isMobileWidth(context.vpWidth);
    final padH = isMobile ? 14.0 : 20.0;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppTokens.surface,
        border: Border(
          bottom: BorderSide(color: AppTokens.border, width: 1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (configTabs != null && configTabs!.isNotEmpty)
            Container(
              padding: EdgeInsets.fromLTRB(padH, 10, padH, 6),
              child: Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: configTabs!.map((tab) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: tab.onTap,
                                borderRadius: BorderRadius.circular(
                                    AppTokens.radiusControl),
                                child: Container(
                                  height: 42,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: tab.selected
                                        ? AppTokens.tint(accent, 0.92)
                                        : AppTokens.surface,
                                    borderRadius: BorderRadius.circular(
                                        AppTokens.radiusControl),
                                    border: Border.all(
                                      color: tab.selected
                                          ? accent
                                          : AppTokens.border,
                                      width: tab.selected ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        tab.icon,
                                        size: 18,
                                        color: tab.selected
                                            ? accent
                                            : AppTokens.muted,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        tab.label,
                                        style: TextStyle(
                                          fontSize: context.fs.sm,
                                          fontWeight: FontWeight.w600,
                                          color: tab.selected
                                              ? accent
                                              : AppTokens.ink,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  if (trailingLogo != null) ...[
                    const SizedBox(width: 10),
                    trailingLogo!,
                  ],
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              padH,
              configTabs != null ? 6 : 12,
              padH,
              12,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wrapActions = constraints.maxWidth < 680;
                final titleBlock = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: context.fs.xl,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.inkStrong,
                        height: 1.2,
                      ),
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: context.fs.sm,
                          color: AppTokens.muted,
                        ),
                      ),
                    ],
                  ],
                );

                final actionWrap = Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: actions,
                );

                if (wrapActions) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (leading != null && configTabs == null) ...[
                            leading!,
                            const SizedBox(width: 10),
                          ],
                          Expanded(child: titleBlock),
                          if (trailingLogo != null && configTabs == null) ...[
                            const SizedBox(width: 10),
                            trailingLogo!,
                          ],
                        ],
                      ),
                      if (actions.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        actionWrap,
                      ],
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (leading != null && configTabs == null) ...[
                      leading!,
                      const SizedBox(width: 12),
                    ],
                    Expanded(child: titleBlock),
                    if (actions.isNotEmpty) ...[
                      const SizedBox(width: 12),
                      actionWrap,
                    ],
                    if (trailingLogo != null && configTabs == null) ...[
                      const SizedBox(width: 12),
                      trailingLogo!,
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Prototype `.hbtn` header action button (secondary bordered or primary accent).
class AppHeaderActionButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool primary;
  final bool active;
  final int? badgeCount;

  const AppHeaderActionButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.primary = false,
    this.active = false,
    this.badgeCount,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final bg = primary
        ? accent
        : (active ? AppTokens.tint(accent, 0.92) : AppTokens.surface);
    final border = primary || active ? accent : AppTokens.border;
    final fg = primary
        ? Colors.white
        : (active ? accent : const Color(0xFF25303D));

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTokens.radiusControl),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(AppTokens.radiusControl),
            border: Border.all(color: border, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: primary ? Colors.white : accent),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: context.fs.sm,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
              if (badgeCount != null && badgeCount! > 0) ...[
                const SizedBox(width: 6),
                Container(
                  constraints: const BoxConstraints(minWidth: 20),
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: primary ? Colors.white : accent,
                    borderRadius:
                        BorderRadius.circular(AppTokens.radiusPill),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$badgeCount',
                    style: TextStyle(
                      fontSize: context.fs.xs,
                      fontWeight: FontWeight.w700,
                      color: primary ? accent : Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
