import 'package:flutter/material.dart';
import 'app_breakpoints.dart';

/// Responsive typography scale (`--fs-*` tokens from POS Breakpoint Handoff).
class AppTypeScale {
  final double xs;
  final double sm;
  final double base;
  final double md;
  final double lg;
  final double xl;
  final double clock;

  const AppTypeScale({
    required this.xs,
    required this.sm,
    required this.base,
    required this.md,
    required this.lg,
    required this.xl,
    required this.clock,
  });

  static const AppTypeScale mobile = AppTypeScale(
    xs: 12,
    sm: 13,
    base: 14,
    md: 15,
    lg: 17,
    xl: 22,
    clock: 20,
  );

  static const AppTypeScale tablet = AppTypeScale(
    xs: 11,
    sm: 12,
    base: 13,
    md: 14,
    lg: 16,
    xl: 20,
    clock: 18,
  );

  static const AppTypeScale laptop = AppTypeScale(
    xs: 12,
    sm: 13,
    base: 14,
    md: 15,
    lg: 17,
    xl: 22,
    clock: 20,
  );

  static const AppTypeScale desktop = AppTypeScale(
    xs: 12,
    sm: 14,
    base: 15,
    md: 16,
    lg: 18,
    xl: 24,
    clock: 22,
  );

  static AppTypeScale forTier(AppTier tier) {
    switch (tier) {
      case AppTier.mobile:
        return mobile;
      case AppTier.tablet:
        return tablet;
      case AppTier.laptop:
        return laptop;
      case AppTier.desktop:
        return desktop;
    }
  }
}

/// Icon size scale (`.i.sm`, `.i`, `.i.big`).
class AppIconScale {
  final double sm;
  final double md;
  final double big;

  const AppIconScale({
    this.sm = 18.0,
    this.md = 22.0,
    this.big = 30.0,
  });

  static const AppIconScale standard = AppIconScale();
}

/// POS zone dimensions by tier (Tablet 768–1023, Laptop 1024–1279, Desktop ≥1280).
class PosZoneDims {
  final double railWidth;
  final double cartDefaultWidth;
  final double cartMinWidth;
  final double splitterWidth;
  final double payButtonHeight;
  final double footerHeight;
  final double menuMinL;
  final double menuMinM;
  final double menuMinS;

  const PosZoneDims({
    required this.railWidth,
    required this.cartDefaultWidth,
    this.cartMinWidth = 260.0,
    this.splitterWidth = 14.0,
    required this.payButtonHeight,
    required this.footerHeight,
    required this.menuMinL,
    required this.menuMinM,
    required this.menuMinS,
  });

  static const PosZoneDims tablet = PosZoneDims(
    railWidth: 118,
    cartDefaultWidth: 320,
    payButtonHeight: 48,
    footerHeight: 124,
    menuMinL: 200,
    menuMinM: 130,
    menuMinS: 100,
  );

  static const PosZoneDims laptop = PosZoneDims(
    railWidth: 126,
    cartDefaultWidth: 350,
    payButtonHeight: 50,
    footerHeight: 128,
    menuMinL: 220,
    menuMinM: 165,
    menuMinS: 130,
  );

  static const PosZoneDims desktop = PosZoneDims(
    railWidth: 134,
    cartDefaultWidth: 400,
    payButtonHeight: 52,
    footerHeight: 132,
    menuMinL: 240,
    menuMinM: 188,
    menuMinS: 145,
  );

  static PosZoneDims forTier(AppTier tier) {
    switch (tier) {
      case AppTier.mobile:
      case AppTier.tablet:
        return tablet;
      case AppTier.laptop:
        return laptop;
      case AppTier.desktop:
        return desktop;
    }
  }

  double menuMinWidth(String sizeKey) {
    final s = sizeKey.toLowerCase();
    if (s == 'lg' || s == 'l' || s == 'large') return menuMinL;
    if (s == 'md' || s == 'm' || s == 'medium') return menuMinM;
    return menuMinS;
  }

  static double menuThumbHeight(String sizeKey) {
    final s = sizeKey.toLowerCase();
    if (s == 'lg' || s == 'l' || s == 'large') return 96.0;
    if (s == 'md' || s == 'm' || s == 'medium') return 70.0;
    return 48.0;
  }

  static double menuTileMinHeight(String sizeKey) {
    final s = sizeKey.toLowerCase();
    if (s == 'lg' || s == 'l' || s == 'large') return 110.0;
    if (s == 'md' || s == 'm' || s == 'medium') return 88.0;
    return 68.0;
  }

  static double pinPanelWidth(double screenWidth) {
    return (screenWidth * 0.30).clamp(340.0, 460.0);
  }
}

/// Bootstrap-inspired responsive button size variants (`sm`, `md`, `lg`).
enum AppButtonSize { sm, md, lg }

/// Resolved dimensions for a button at a given screen tier.
class AppButtonMetrics {
  final double height;
  final EdgeInsets padding;
  final double fontSize;
  final double iconSize;
  final double borderRadius;

  const AppButtonMetrics({
    required this.height,
    required this.padding,
    required this.fontSize,
    required this.iconSize,
    required this.borderRadius,
  });

  AppButtonMetrics scaled(double factor) {
    if (factor == 1.0) return this;
    return AppButtonMetrics(
      height: height * factor,
      padding: padding * factor,
      fontSize: fontSize * factor,
      iconSize: iconSize * factor,
      borderRadius: borderRadius * factor,
    );
  }
}

/// Responsive button size scale across [AppTier] (`mobile`, `tablet`, `laptop`, `desktop`).
class AppButtonScale {
  final AppButtonMetrics sm;
  final AppButtonMetrics md;
  final AppButtonMetrics lg;

  const AppButtonScale({
    required this.sm,
    required this.md,
    required this.lg,
  });

  AppButtonScale scaled(double factor) {
    if (factor == 1.0) return this;
    return AppButtonScale(
      sm: sm.scaled(factor),
      md: md.scaled(factor),
      lg: lg.scaled(factor),
    );
  }

  AppButtonMetrics forSize(AppButtonSize size) {
    switch (size) {
      case AppButtonSize.sm:
        return sm;
      case AppButtonSize.md:
        return md;
      case AppButtonSize.lg:
        return lg;
    }
  }

  static const AppButtonScale mobile = AppButtonScale(
    sm: AppButtonMetrics(
      height: 34,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      fontSize: 12,
      iconSize: 15,
      borderRadius: 9,
    ),
    md: AppButtonMetrics(
      height: 42,
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      fontSize: 14,
      iconSize: 18,
      borderRadius: 11,
    ),
    lg: AppButtonMetrics(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      fontSize: 15,
      iconSize: 19,
      borderRadius: 12,
    ),
  );

  static const AppButtonScale tablet = AppButtonScale(
    sm: AppButtonMetrics(
      height: 32,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      fontSize: 11,
      iconSize: 14,
      borderRadius: 9,
    ),
    md: AppButtonMetrics(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      fontSize: 13,
      iconSize: 17,
      borderRadius: 11,
    ),
    lg: AppButtonMetrics(
      height: 48,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      fontSize: 14,
      iconSize: 18,
      borderRadius: 12,
    ),
  );

  static const AppButtonScale laptop = AppButtonScale(
    sm: AppButtonMetrics(
      height: 36,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      fontSize: 13,
      iconSize: 16,
      borderRadius: 10,
    ),
    md: AppButtonMetrics(
      height: 44,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      fontSize: 14,
      iconSize: 18,
      borderRadius: 12,
    ),
    lg: AppButtonMetrics(
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 11),
      fontSize: 15,
      iconSize: 19,
      borderRadius: 12,
    ),
  );

  static const AppButtonScale desktop = AppButtonScale(
    sm: AppButtonMetrics(
      height: 38,
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      fontSize: 14,
      iconSize: 16,
      borderRadius: 10,
    ),
    md: AppButtonMetrics(
      height: 46,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      fontSize: 15,
      iconSize: 18,
      borderRadius: 12,
    ),
    lg: AppButtonMetrics(
      height: 52,
      padding: EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      fontSize: 16,
      iconSize: 20,
      borderRadius: 12,
    ),
  );

  static AppButtonScale forTier(AppTier tier) {
    switch (tier) {
      case AppTier.mobile:
        return mobile;
      case AppTier.tablet:
        return tablet;
      case AppTier.laptop:
        return laptop;
      case AppTier.desktop:
        return desktop;
    }
  }

  static AppButtonScale forWidth(double width) =>
      forTier(AppBreakpoints.tierForWidth(width));
}

/// Inherited scale factor for buttons/controls (e.g. Tablet Mode compact scale).
class AppUiScaleScope extends InheritedWidget {
  final double scale;

  const AppUiScaleScope({
    super.key,
    required this.scale,
    required super.child,
  });

  static double of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppUiScaleScope>()?.scale ??
        1.0;
  }

  @override
  bool updateShouldNotify(AppUiScaleScope oldWidget) =>
      oldWidget.scale != scale;
}

/// Convenient responsive token & tier accessors on [BuildContext].
extension ModularResponsiveExt on BuildContext {
  double get vpWidth => MediaQuery.sizeOf(this).width;
  double get vpHeight => MediaQuery.sizeOf(this).height;

  AppTier get appTier => AppBreakpoints.tierForWidth(vpWidth);
  bool get isMobileTier => appTier == AppTier.mobile;
  bool get isNarrowScreen => vpWidth < AppBreakpoints.narrow;
  bool get isCompactHeight => vpHeight <= AppBreakpoints.compactHeight;
  bool get isLaptopScreen => AppBreakpoints.isLaptopWidth(vpWidth);
  bool get isLargeDesktopScreen => AppBreakpoints.isLargeDesktopWidth(vpWidth);
  bool get canPinSideSection => vpWidth >= AppBreakpoints.tablet;

  AppTypeScale get fs => AppTypeScale.forTier(appTier);
  AppButtonScale get btn =>
      AppButtonScale.forTier(appTier).scaled(AppUiScaleScope.of(this));
  AppIconScale get iconScale => AppIconScale.standard;
  PosZoneDims get posZones => PosZoneDims.forTier(appTier);

  /// Resolves a value across [AppTier] breakpoints with cascade fallback.
  T rv<T>({
    required T mobile,
    T? tablet,
    T? laptop,
    T? desktop,
  }) {
    switch (appTier) {
      case AppTier.mobile:
        return mobile;
      case AppTier.tablet:
        return tablet ?? mobile;
      case AppTier.laptop:
        return laptop ?? tablet ?? mobile;
      case AppTier.desktop:
        return desktop ?? laptop ?? tablet ?? mobile;
    }
  }
}
