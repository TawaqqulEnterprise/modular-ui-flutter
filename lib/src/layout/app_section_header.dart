import 'package:flutter/material.dart';

class AppSectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final TextStyle? style;
  final EdgeInsets padding;

  const AppSectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.style,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: style ??
                  Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
