import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

/// A data class for RRow to hold configuration for each column.
class RCol {
  final int xs;
  final int? sm;
  final int? md;
  final int? lg;
  final int? xl;
  final Widget child;
  final EdgeInsetsGeometry? margin;

  RCol({
    this.xs = 12,
    this.sm,
    this.md,
    this.lg,
    this.xl,
    required this.child,
    this.margin,
  });
}

/// A wrapper around ResponsiveGridRow that accepts RCol objects and applies a default margin to them.
class RRow extends StatelessWidget {
  final List<RCol> children;
  final CrossAxisAlignment crossAxisAlignment;
  final EdgeInsetsGeometry margin;

  const RRow({
    super.key,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.margin = const EdgeInsets.fromLTRB(2.0, 0.0, 2.0, 8.0),
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridRow(
      crossAxisAlignment: crossAxisAlignment,
      children: children.map((col) => ResponsiveGridCol(
        xs: col.xs,
        sm: col.sm,
        md: col.md??(12/children.length).floor(),
        lg: col.lg,
        xl: col.xl,
        child: Container(
          margin: col.margin ?? margin,
          child: col.child,
        ),
      )).toList(),
    );
  }
}
