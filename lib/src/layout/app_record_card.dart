import 'package:flutter/material.dart';
import '../responsive/app_breakpoints.dart';
import '../responsive/app_responsive.dart';
import '../theme/app_tokens.dart';

class AppRecordMetaItem {
  final IconData icon;
  final String text;

  const AppRecordMetaItem({required this.icon, required this.text});
}

/// Prototype `.abtn` 44–48px rounded-14 card icon action button (View / Edit / Delete).
class AppCardActionButton extends StatelessWidget {
  final IconData icon;
  final String? tooltip;
  final VoidCallback? onTap;
  final bool destructive;
  final bool active;
  final double size;

  const AppCardActionButton({
    super.key,
    required this.icon,
    this.tooltip,
    this.onTap,
    this.destructive = false,
    this.active = false,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final Color bg;
    final Color border;
    final Color fg;

    if (destructive) {
      bg = AppTokens.roseBgSoft;
      border = const Color(0xFFFFE0E4);
      fg = AppTokens.rose;
    } else if (active) {
      bg = accent;
      border = accent;
      fg = Colors.white;
    } else {
      bg = const Color(0xFFF6F7F9);
      border = AppTokens.border;
      fg = const Color(0xFF25303D);
    }

    final btn = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 20, color: fg),
        ),
      ),
    );

    if (tooltip != null && tooltip!.isNotEmpty) {
      return Tooltip(message: tooltip!, child: btn);
    }
    return btn;
  }
}

/// Prototype `.rcard` unified responsive list/grid card used across management screens.
class AppRecordCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? avatarText;
  final IconData? avatarIcon;
  final Widget? avatarWidget;
  final bool squareAvatar;
  final Widget? statusPill;
  final List<AppRecordMetaItem> meta;
  final List<Widget> actions;
  final bool dimmed;
  final bool gridStyle;
  final VoidCallback? onTap;

  const AppRecordCard({
    super.key,
    required this.title,
    this.subtitle,
    this.avatarText,
    this.avatarIcon,
    this.avatarWidget,
    this.squareAvatar = false,
    this.statusPill,
    this.meta = const [],
    this.actions = const [],
    this.dimmed = false,
    this.gridStyle = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final avatarBg = AppTokens.tint(accent, 0.88);

    return Opacity(
      opacity: dimmed ? 0.62 : 1.0,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact =
              gridStyle || constraints.maxWidth < AppBreakpoints.pageCardWrap;
          final avatarSize = constraints.maxWidth < 640 ? 46.0 : 54.0;

          final avatar = avatarWidget ??
              Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  color: avatarBg,
                  shape:
                      squareAvatar ? BoxShape.rectangle : BoxShape.circle,
                  borderRadius: squareAvatar
                      ? BorderRadius.circular(16)
                      : null,
                ),
                alignment: Alignment.center,
                child: avatarIcon != null
                    ? Icon(avatarIcon, size: 24, color: accent)
                    : Text(
                        (avatarText ?? '?').isNotEmpty
                            ? avatarText![0].toUpperCase()
                            : '?',
                        style: TextStyle(
                          fontSize: context.fs.xl,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
              );

          final titleSection = Row(
            children: [
              avatar,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: context.fs.lg,
                            fontWeight: FontWeight.w700,
                            color: AppTokens.inkStrong,
                          ),
                        ),
                        if (statusPill != null) statusPill!,
                      ],
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: context.fs.sm,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.mutedAlt,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );

          final metaColumn = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: meta
                .where((m) => m.text.isNotEmpty)
                .map(
                  (m) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.5),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(m.icon, size: 16, color: AppTokens.mutedAlt),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            m.text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: context.fs.sm,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF344054),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          );

          final actionRow = Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: actions,
          );

          return Material(
            color: AppTokens.surface,
            borderRadius: BorderRadius.circular(AppTokens.radiusRecord),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(AppTokens.radiusRecord),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isCompact ? 16 : 20,
                  vertical: isCompact ? 14 : 16,
                ),
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(AppTokens.radiusRecord),
                  border: Border.all(color: AppTokens.border),
                ),
                child: gridStyle
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          titleSection,
                          if (meta.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            metaColumn,
                          ],
                          if (actions.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            const Divider(
                                height: 1, color: AppTokens.border),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: actionRow,
                            ),
                          ],
                        ],
                      )
                    : isCompact
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Expanded(child: titleSection),
                                  if (actions.isNotEmpty) ...[
                                    const SizedBox(width: 10),
                                    actionRow,
                                  ],
                                ],
                              ),
                              if (meta.isNotEmpty) ...[
                                const SizedBox(height: 10),
                                const Divider(
                                    height: 1, color: AppTokens.border),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 18,
                                  runSpacing: 6,
                                  children: meta
                                      .where((m) => m.text.isNotEmpty)
                                      .map(
                                        (m) => Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(m.icon,
                                                size: 16,
                                                color: AppTokens.mutedAlt),
                                            const SizedBox(width: 6),
                                            Text(
                                              m.text,
                                              style: TextStyle(
                                                fontSize: context.fs.sm,
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    const Color(0xFF344054),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                      .toList(),
                                ),
                              ],
                            ],
                          )
                        : Row(
                            children: [
                              Expanded(flex: 5, child: titleSection),
                              if (meta.isNotEmpty) ...[
                                const SizedBox(width: 16),
                                Expanded(flex: 5, child: metaColumn),
                              ],
                              if (actions.isNotEmpty) ...[
                                const SizedBox(width: 16),
                                actionRow,
                              ],
                            ],
                          ),
              ),
            ),
          );
        },
      ),
    );
  }
}
