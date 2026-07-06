import 'package:flutter/material.dart';

class AppProgressIndicator extends StatelessWidget {
  final double fontSize;
  final bool showMessage;
  final String message;
  final double padding;
  final double borderRadius;

  const AppProgressIndicator({
    super.key,
    this.fontSize = 10,
    this.showMessage = true,
    this.message = 'Please wait',
    this.padding = 12.0,
    this.borderRadius = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: padding / 4),
            CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
            if (showMessage)
              Padding(
                padding: EdgeInsets.only(top: padding),
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: fontSize),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
