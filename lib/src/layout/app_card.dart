import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final double borderRadius;
  final Color? borderColor;
  final Color? color;
  final TextStyle? titleStyle;
  final double spacing;

  const AppCard({
    super.key,
    this.title,
    required this.children,
    this.padding = const EdgeInsets.all(20),
    this.margin = const EdgeInsets.only(bottom: 20),
    this.borderRadius = 16,
    this.borderColor,
    this.color,
    this.titleStyle,
    this.spacing = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? Theme.of(context).dividerColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null && title!.isNotEmpty) ...[
            Text(
              title!,
              style: titleStyle ??
                  const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
            ),
            SizedBox(height: spacing),
          ],
          ...children,
        ],
      ),
    );
  }
}
