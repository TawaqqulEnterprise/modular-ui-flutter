import 'package:flutter/material.dart';
import 'app_progress_indicator.dart';

class AppLoadingMoreIndicator extends StatelessWidget {
  final bool isLoading;
  final EdgeInsets? padding;
  final double defaultPadding;

  const AppLoadingMoreIndicator({
    super.key,
    required this.isLoading,
    this.padding,
    this.defaultPadding = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.only(bottom: defaultPadding),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        height: isLoading ? 112 : 0,
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            switchInCurve: Curves.easeInOut,
            switchOutCurve: Curves.easeInOut,
            child: isLoading ? const AppProgressIndicator() : null,
          ),
        ),
      ),
    );
  }
}
