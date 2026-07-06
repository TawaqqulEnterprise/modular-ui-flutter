import 'package:flutter/material.dart';

class CustomSwitchTile extends StatelessWidget {
  final String label;
  final Widget? infoWidget;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeThumbColor;
  final Color? activeTrackColor;
  final double scale;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? textColor;

  const CustomSwitchTile({
    super.key,
    required this.label,
    this.infoWidget,
    required this.value,
    required this.onChanged,
    this.activeThumbColor,
    this.activeTrackColor,
    this.scale = 0.8,
    this.fontSize = 13,
    this.fontWeight = FontWeight.w500,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: textColor ?? Theme.of(context).textTheme.bodyMedium?.color,
            fontWeight: fontWeight,
            fontSize: fontSize,
          ),
        ),
        if (infoWidget != null) infoWidget!,
        const Spacer(),
        Transform.scale(
          scale: scale,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: activeThumbColor,
            activeTrackColor: activeTrackColor,
          ),
        ),
      ],
    );
  }
}
