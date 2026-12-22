import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import '../responsive/app_breakpoints.dart';

/// Auto-fill responsive grid powered by `responsive_grid: ^2.4.4` (`ResponsiveGridList`)
/// for auto-fill layouts (menu cards, 310px record cards, 300px KDS cards, 116px table tiles),
/// with optional fixed column count on mobile (< 768 dp).
class AppAutoGrid extends StatelessWidget {
  final List<Widget> children;
  final double desiredItemWidth;
  final double minSpacing;
  final int? mobileColumns;
  final bool scroll;
  final bool squareCells;
  final EdgeInsetsGeometry? padding;

  const AppAutoGrid({
    super.key,
    required this.children,
    required this.desiredItemWidth,
    this.minSpacing = 12,
    this.mobileColumns,
    this.scroll = true,
    this.squareCells = false,
    this.padding,
  });

  /// Preset for standard management record card grids (1 col mobile, auto-fill min 310px).
  factory AppAutoGrid.cardList({
    Key? key,
    required List<Widget> children,
    double minSpacing = 14,
    bool scroll = true,
    EdgeInsetsGeometry? padding,
  }) {
    return AppAutoGrid(
      key: key,
      desiredItemWidth: 310,
      minSpacing: minSpacing,
      mobileColumns: 1,
      scroll: scroll,
      padding: padding,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final isMobile = AppBreakpoints.isMobileWidth(width);

        double effectiveDesiredWidth = desiredItemWidth;
        if (isMobile && mobileColumns != null && mobileColumns! > 0) {
          if (mobileColumns == 1) {
            final content = ListView.separated(
              shrinkWrap: !scroll,
              physics: scroll
                  ? const AlwaysScrollableScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              padding: padding ?? EdgeInsets.zero,
              itemCount: children.length,
              separatorBuilder: (_, _) => SizedBox(height: minSpacing),
              itemBuilder: (_, i) => children[i],
            );
            return content;
          }
          // Compute exact width so ResponsiveGridList places `mobileColumns` per row.
          final padH = padding is EdgeInsets
              ? (padding as EdgeInsets).horizontal
              : 0.0;
          final avail = (width - padH - (minSpacing * (mobileColumns! + 1)))
              .clamp(60.0, width);
          effectiveDesiredWidth = (avail / mobileColumns!) - 1;
        }

        final grid = ResponsiveGridList(
          desiredItemWidth: effectiveDesiredWidth,
          minSpacing: minSpacing,
          scroll: scroll,
          squareCells: squareCells,
          children: children,
        );

        if (padding != null) {
          return Padding(padding: padding!, child: grid);
        }
        return grid;
      },
    );
  }
}

/// Fixed-columns-per-breakpoint grid backed by `ResponsiveGridRow` / `ResponsiveGridCol`
/// (e.g. `4/3/2/1` for Printers/Orders/Tables/Kitchen, `4/3/1` for Active Orders).
class AppResponsiveColumns extends StatelessWidget {
  final List<Widget> children;

  /// Columns per row on each tier (must divide 12 cleanly: 1, 2, 3, 4, 6, 12).
  final int xsCols;
  final int smCols;
  final int mdCols;
  final int lgCols;
  final int xlCols;
  final double gap;
  final CrossAxisAlignment crossAxisAlignment;

  const AppResponsiveColumns({
    super.key,
    required this.children,
    this.xsCols = 1,
    this.smCols = 1,
    this.mdCols = 2,
    this.lgCols = 3,
    this.xlCols = 4,
    this.gap = 12,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  /// Preset for Printers / Orders / Tables / Kitchen Stations (4 desktop, 3 laptop, 2 tablet, 1 mobile).
  factory AppResponsiveColumns.grid4321({
    Key? key,
    required List<Widget> children,
    double gap = 14,
  }) {
    return AppResponsiveColumns(
      key: key,
      xsCols: 1,
      smCols: 1,
      mdCols: 2,
      lgCols: 3,
      xlCols: 4,
      gap: gap,
      children: children,
    );
  }

  /// Preset for Active Orders (4 desktop, 3 laptop/tablet, 1 mobile).
  factory AppResponsiveColumns.grid431({
    Key? key,
    required List<Widget> children,
    double gap = 14,
  }) {
    return AppResponsiveColumns(
      key: key,
      xsCols: 1,
      smCols: 1,
      mdCols: 3,
      lgCols: 3,
      xlCols: 4,
      gap: gap,
      children: children,
    );
  }

  int _span(int cols) => (12 ~/ cols.clamp(1, 12)).clamp(1, 12);

  @override
  Widget build(BuildContext context) {
    final halfGap = gap / 2;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0),
      child: ResponsiveGridRow(
        crossAxisAlignment: crossAxisAlignment,
        children: children
            .map(
              (child) => ResponsiveGridCol(
                xs: _span(xsCols),
                sm: _span(smCols),
                md: _span(mdCols),
                lg: _span(lgCols),
                xl: _span(xlCols),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(halfGap, 0, halfGap, gap),
                  child: child,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
