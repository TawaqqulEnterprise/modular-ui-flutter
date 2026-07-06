import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppErrorWidget extends StatelessWidget {
  final Object? error;
  final String? message;
  final bool textOnly;
  final double padding;

  const AppErrorWidget({
    super.key,
    this.error,
    this.message,
    this.textOnly = false,
    this.padding = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      debugPrint('AppErrorWidget error: $error');
    }

    if (textOnly) {
      return Text(
        message ??
            'Something went wrong!\n${kDebugMode ? "${error is FlutterErrorDetails ? (error as FlutterErrorDetails).summary : error ?? '(No error details)'}" : ""}',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 250, maxHeight: 300),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.report,
                size: 60,
                color: Theme.of(context).colorScheme.error,
              ),
              SizedBox(height: padding / 6),
              Text(
                'Oops!',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              SizedBox(height: padding / 4),
              Text(
                message ?? 'Something went wrong.\nPlease try again later.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: padding / 2),
              // Only show error details to UI on Debug Mode
              if (kDebugMode)
                Text(
                  "${error is FlutterErrorDetails ? (error as FlutterErrorDetails).summary : error ?? '(No error details)'}",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w100,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
