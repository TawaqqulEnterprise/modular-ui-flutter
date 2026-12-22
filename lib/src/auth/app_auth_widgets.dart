import 'package:flutter/material.dart';
import '../responsive/app_breakpoints.dart';
import '../responsive/app_responsive.dart';
import '../theme/app_tokens.dart';

/// Dynamic theme-driven login backdrop matching `.lg` CSS:
/// linear gradient `accent → mix(accent 55%, black)` + 2 radial glows + 2 subtle white blobs.
class AppAuthBackdrop extends StatelessWidget {
  final Widget child;
  final Widget? topOverlay;
  final Color? accentColor;

  const AppAuthBackdrop({
    super.key,
    required this.child,
    this.topOverlay,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final accent = accentColor ?? Theme.of(context).colorScheme.primary;
    final darkEnd = AppTokens.darkShade(accent, 0.45);
    final lightGlow = AppTokens.tint(accent, 0.18);
    final darkGlow = AppTokens.darkShade(accent, 0.38);

    return Stack(
      fit: StackFit.expand,
      children: [
        // Base 135deg linear gradient
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [accent, darkEnd],
            ),
          ),
        ),
        // Radial glow top-left
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-0.76, -1.1),
              radius: 1.25,
              colors: [
                lightGlow.withValues(alpha: 0.55),
                Colors.transparent,
              ],
            ),
          ),
        ),
        // Radial glow bottom-right
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(1.1, 1.2),
              radius: 1.15,
              colors: [
                darkGlow.withValues(alpha: 0.65),
                Colors.transparent,
              ],
            ),
          ),
        ),
        // Decorative Blob 1 (top-left, 7% white)
        Positioned(
          top: -120,
          left: -80,
          child: IgnorePointer(
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),
          ),
        ),
        // Decorative Blob 2 (bottom-right, 5% white)
        Positioned(
          right: -140,
          bottom: -180,
          child: IgnorePointer(
            child: Container(
              width: 520,
              height: 520,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
        ),
        // Main content
        SafeArea(child: child),
        // Optional floating theme swatch pill
        if (topOverlay != null) topOverlay!,
      ],
    );
  }
}

/// Centered white login card matching `.lg .card` + `.topbrand` header.
class AppAuthCard extends StatelessWidget {
  final String brandTitle;
  final String brandSubtitle;
  final Widget? brandMark;
  final Widget child;
  final double? maxWidth;

  const AppAuthCard({
    super.key,
    required this.brandTitle,
    required this.brandSubtitle,
    this.brandMark,
    required this.child,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final isMobile = AppBreakpoints.isMobileWidth(context.vpWidth);
    final isCompactH = context.isCompactHeight;

    final effectiveMaxWidth = maxWidth ?? (isMobile ? 430.0 : 1040.0);
    final padH = isMobile ? 18.0 : (context.vpWidth <= 920 ? 18.0 : 30.0);
    final padV = isCompactH ? 14.0 : (isMobile ? 20.0 : 24.0);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isMobile ? 16 : 24,
          isMobile ? 58 : (isCompactH ? 12 : 24),
          isMobile ? 16 : 24,
          isCompactH ? 12 : 24,
        ),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
          padding: EdgeInsets.symmetric(horizontal: padH, vertical: padV),
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: BorderRadius.circular(AppTokens.radiusAuthCard),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF062816).withValues(alpha: 0.36),
                blurRadius: 60,
                offset: const Offset(0, 24),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // .topbrand
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  brandMark ??
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          brandTitle.length <= 4
                              ? brandTitle.toLowerCase()
                              : brandTitle.substring(0, 3).toLowerCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        brandTitle,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppTokens.inkDark,
                          height: 1.2,
                        ),
                      ),
                      Text(
                        brandSubtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.muted,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: isCompactH ? 10 : 16),
              const Divider(
                  height: 1, thickness: 1, color: AppTokens.loginBorder),
              SizedBox(height: isCompactH ? 10 : 18),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// Bordered login step column matching `.lg .col` (`off` / `hot` states).
class AppStepColumn extends StatelessWidget {
  final int stepNumber;
  final String title;
  final Widget? trailingHeader;
  final Widget child;
  final bool enabled;
  final bool highlighted;

  const AppStepColumn({
    super.key,
    required this.stepNumber,
    required this.title,
    this.trailingHeader,
    required this.child,
    this.enabled = true,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final isCompactH = context.isCompactHeight;
    final isNarrow = context.vpWidth <= 920;

    return Opacity(
      opacity: enabled ? 1.0 : 0.45,
      child: IgnorePointer(
        ignoring: !enabled,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.all(isCompactH ? 12 : (isNarrow ? 14 : 18)),
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: highlighted ? accent : AppTokens.loginBorder,
              width: highlighted ? 1.5 : 1.0,
            ),
            boxShadow: highlighted
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.16),
                      blurRadius: 0,
                      spreadRadius: 3,
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: accent,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$stepNumber',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.65,
                        color: accent,
                      ),
                    ),
                  ),
                  if (trailingHeader != null) trailingHeader!,
                ],
              ),
              SizedBox(height: isCompactH ? 8 : 12),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// 4-digit PIN display boxes matching `.lg .pins` & `.lg .pbox`.
class AppPinBoxes extends StatelessWidget {
  final String pin;
  final int length;
  final bool hasError;

  const AppPinBoxes({
    super.key,
    required this.pin,
    this.length = 4,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final isCompactH = context.isCompactHeight;
    final isNarrow = context.vpWidth <= 920;

    final boxW = isNarrow ? 42.0 : 50.0;
    final boxH = isCompactH ? 44.0 : (isNarrow ? 48.0 : 54.0);
    final gap = isNarrow ? 6.0 : 10.0;

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(length, (i) {
          final filled = i < pin.length;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: boxW,
            height: boxH,
            margin: EdgeInsets.symmetric(horizontal: gap / 2),
            decoration: BoxDecoration(
              color: filled
                  ? AppTokens.tint(accent, 0.92)
                  : AppTokens.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: hasError
                    ? AppTokens.rose
                    : (filled ? accent : AppTokens.loginBorder),
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: filled
                ? Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: AppTokens.inkDark,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          );
        }),
      ),
    );
  }
}

/// 3x4 PIN keypad matching `.lg .pad`: 1-9, accent `C`, `0`, accent `⌫`.
class AppPinPad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onClear;
  final VoidCallback onBackspace;

  const AppPinPad({
    super.key,
    required this.onDigit,
    required this.onClear,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    final keyHeight = context.isCompactHeight ? 42.0 : 50.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _row(context, ['1', '2', '3'], keyHeight),
        const SizedBox(height: 8),
        _row(context, ['4', '5', '6'], keyHeight),
        const SizedBox(height: 8),
        _row(context, ['7', '8', '9'], keyHeight),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _key(
                context,
                height: keyHeight,
                isAction: true,
                onTap: onClear,
                child: const Text(
                  'C',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _key(
                context,
                height: keyHeight,
                onTap: () => onDigit('0'),
                child: const Text(
                  '0',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.inkDark,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _key(
                context,
                height: keyHeight,
                isAction: true,
                onTap: onBackspace,
                child: const Icon(
                  Icons.backspace_outlined,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _row(BuildContext context, List<String> digits, double h) {
    return Row(
      children: [
        for (int i = 0; i < digits.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: _key(
              context,
              height: h,
              onTap: () => onDigit(digits[i]),
              child: Text(
                digits[i],
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.inkDark,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _key(
    BuildContext context, {
    required double height,
    required Widget child,
    required VoidCallback onTap,
    bool isAction = false,
  }) {
    final accent = Theme.of(context).colorScheme.primary;
    return Material(
      color: isAction ? accent : AppTokens.inputFill,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isAction ? accent : AppTokens.loginBorder,
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

/// Mobile segmented progress bar matching `.msteps`.
class AppStepProgress extends StatelessWidget {
  final int totalSteps;
  final int currentStep;

  const AppStepProgress({
    super.key,
    required this.totalSteps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Row(
      children: List.generate(totalSteps, (i) {
        final active = (i + 1) <= currentStep;
        return Expanded(
          child: Container(
            height: 5,
            margin: EdgeInsets.only(right: i < totalSteps - 1 ? 6 : 0),
            decoration: BoxDecoration(
              color: active ? accent : const Color(0xFFE1E6EC),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        );
      }),
    );
  }
}

class AppSwatchOption {
  final String name;
  final Color color;

  const AppSwatchOption({required this.name, required this.color});
}

/// Floating pill of theme accent swatches matching `.lg .ltheme` & `.lsw`.
class AppAccentSwatchBar extends StatelessWidget {
  final List<AppSwatchOption> options;
  final Color selectedColor;
  final ValueChanged<AppSwatchOption> onSelected;

  const AppAccentSwatchBar({
    super.key,
    required this.options,
    required this.selectedColor,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: options.map((opt) {
          final isSelected = opt.color.toARGB32() == selectedColor.toARGB32();
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3.5),
            child: Tooltip(
              message: opt.name,
              child: GestureDetector(
                onTap: () => onSelected(opt),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: opt.color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected
                            ? AppTokens.inkDark
                            : const Color(0xFFCBD5E1),
                        spreadRadius: isSelected ? 2.2 : 1.0,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Staff profile selector tile matching `.lg .prof` (desktop) and `.lg .ubox` (mobile).
class AppProfileTile extends StatelessWidget {
  final String name;
  final String role;
  final Widget? avatar;
  final VoidCallback onTap;
  final bool compact;

  const AppProfileTile({
    super.key,
    required this.name,
    required this.role,
    this.avatar,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final tint = AppTokens.tint(accent, 0.90);

    if (compact) {
      return Material(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFD9DFE6),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                avatar ??
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: tint,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(Icons.person_outline,
                          color: accent, size: 26),
                    ),
                const SizedBox(height: 8),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.inkDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  role,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppTokens.mutedAlt,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        hoverColor: AppTokens.inputFill,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              avatar ??
                  Container(
                    width: 108,
                    height: 108,
                    decoration: BoxDecoration(
                      color: tint,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    alignment: Alignment.center,
                    child:
                        Icon(Icons.person_outline, color: accent, size: 42),
                  ),
              const SizedBox(height: 8),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.inkDark,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                role,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Accent text link button matching `.lg .link` & `.lg .lfoot button`.
class AppLinkButton extends StatelessWidget {
  final String label;
  final IconData? leadingIcon;
  final VoidCallback? onTap;
  final double fontSize;
  final Color? color;

  const AppLinkButton({
    super.key,
    required this.label,
    this.leadingIcon,
    this.onTap,
    this.fontSize = 14,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, size: fontSize + 3, color: effectiveColor),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
                color: effectiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
