import 'package:responsive_grid/responsive_grid.dart';

/// Four primary layout tiers from POS Breakpoint Handoff:
/// - [mobile]: 0–767 dp
/// - [tablet]: 768–1023 dp
/// - [laptop]: 1024–1279 dp
/// - [desktop]: ≥1280 dp
enum AppTier {
  mobile,
  tablet,
  laptop,
  desktop,
}

/// Centralized responsive breakpoints synced with `responsive_grid: ^2.4.4`.
class AppBreakpoints {
  AppBreakpoints._();

  /// Secondary threshold: cards & forms collapse to 1 column below 600 dp.
  static const double narrow = 600.0;

  /// Primary Mobile vs Tablet/Desktop threshold.
  static const double mobile = 768.0;

  /// Tablet vs Laptop threshold (also enables Pin-a-Section).
  static const double tablet = 1024.0;

  /// Laptop vs Large Desktop threshold.
  static const double laptop = 1280.0;

  /// Secondary component thresholds from handoff spec.
  static const double loginStack = 920.0;
  static const double pageCardWrap = 900.0;
  static const double compactHeight = 640.0;

  /// Initializes global `responsive_grid` breakpoints so:
  /// - `xs`: < 600 (narrow mobile)
  /// - `sm`: 600–767 (wide mobile)
  /// - `md`: 768–1023 (tablet)
  /// - `lg`: 1024–1279 (laptop)
  /// - `xl`: >= 1280 (desktop)
  static void init() {
    ResponsiveGridBreakpoints.value = ResponsiveGridBreakpoints(
      xs: narrow,
      sm: mobile,
      md: tablet,
      lg: laptop,
    );
  }

  static AppTier tierForWidth(double width) {
    if (width < mobile) return AppTier.mobile;
    if (width < tablet) return AppTier.tablet;
    if (width < laptop) return AppTier.laptop;
    return AppTier.desktop;
  }

  static bool isNarrowWidth(double width) => width < narrow;
  static bool isMobileWidth(double width) => width < mobile;
  static bool isTabletWidth(double width) => width >= mobile && width < tablet;
  static bool isLaptopWidth(double width) => width >= tablet && width < laptop;
  static bool isDesktopWidth(double width) => width >= tablet;
  static bool isLargeDesktopWidth(double width) => width >= laptop;
}
