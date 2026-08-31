import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../buttons/app_icon_button.dart';

enum AppTextFieldType {
  general,
  search,
  currency,
}

class AppTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? initialValue;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool autofocus;
  final bool obscureText;
  final double? fontSize;
  final int? minLines;
  final int maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? hintText;
  final String? labelText;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final EdgeInsets contentPadding;
  final Function(String text)? onChanged;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onTapClearButton;
  final List<TextInputFormatter>? inputFormatters;
  final bool showCounter;
  final bool showBorder;
  final AppTextFieldType type;
  final String currencyCode;
  final double borderRadius;

  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final FocusNode? focusNode;

  const AppTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.autofocus = false,
    this.obscureText = false,
    this.fontSize,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.hintText,
    this.labelText,
    this.prefixWidget,
    this.suffixWidget,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    this.onChanged,
    this.onEditingComplete,
    this.onTapClearButton,
    this.inputFormatters,
    this.showCounter = false,
    this.showBorder = true,
    this.type = AppTextFieldType.general,
    this.currencyCode = 'Rp',
    this.borderRadius = 8.0,
    this.validator,
    this.onSaved,
    this.focusNode,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    textEditingController = widget.controller ?? TextEditingController(text: widget.initialValue);
    super.initState();
  }

  void onChanged(String val) {
    if (widget.onChanged != null) {
      widget.onChanged!(val);
    }
    setState(() {});
  }

  TextInputType? textInputType() {
    if (widget.keyboardType != null) {
      return widget.keyboardType!;
    }
    if (widget.type == AppTextFieldType.currency) {
      return TextInputType.number;
    }
    return null;
  }

  List<TextInputFormatter>? inputFormatters() {
    if (widget.inputFormatters != null) {
      return widget.inputFormatters!;
    }
    if (widget.type == AppTextFieldType.currency) {
      return [FilteringTextInputFormatter.digitsOnly];
    }
    return null;
  }

  TextInputAction? textInputAction() {
    if (widget.textInputAction != null) {
      return widget.textInputAction!;
    }
    if (widget.type == AppTextFieldType.search) {
      return TextInputAction.search;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: widget.enabled ? 1.0 : 0.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.labelText != null && widget.labelText != '')
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                widget.labelText!,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: widget.fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          TextFormField(
            controller: textEditingController,
            onChanged: onChanged,
            onEditingComplete: widget.onEditingComplete,
            validator: widget.validator,
            onSaved: widget.onSaved,
            focusNode: widget.focusNode,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            onTap: widget.onTap,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            cursorColor: Theme.of(context).colorScheme.primary,
            cursorWidth: 1.5,
            autofocus: widget.autofocus,
            obscureText: widget.obscureText,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,
            maxLengthEnforcement: MaxLengthEnforcement.enforced,
            keyboardType: textInputType(),
            textInputAction: textInputAction(),
            inputFormatters: inputFormatters(),
            decoration: InputDecoration(
              counterText: widget.showCounter ? null : '',
              isDense: true,
              filled: true,
              fillColor: Theme.of(context).colorScheme.surface,
              prefixIcon: prefix(context),
              suffixIcon: suffix(context),
              hintText: widget.hintText,
              hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: widget.fontSize,
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              contentPadding: widget.contentPadding,
              constraints: widget.maxLines == 1 ? const BoxConstraints(minHeight: 52, maxHeight: 52) : null,
              focusedBorder: widget.showBorder
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(widget.borderRadius),
                      ),
                      borderSide: BorderSide(
                        width: 0.5,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    )
                  : InputBorder.none,
              focusedErrorBorder: widget.showBorder
                  ? OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius),
                ),
                borderSide: BorderSide(
                  width: 0.5,
                  color: Theme.of(context).colorScheme.primary,
                ),
              )
                  : InputBorder.none,
              errorBorder: widget.showBorder
                  ? OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius),
                ),
                borderSide: BorderSide(
                  width: 0.5,
                  color: Theme.of(context).colorScheme.primary,
                ),
              )
                  : InputBorder.none,
              enabledBorder: widget.showBorder
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(widget.borderRadius),
                      ),
                      borderSide: BorderSide(
                        width: 0.5,
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      ),
                    )
                  : InputBorder.none,
              disabledBorder: widget.showBorder
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(widget.borderRadius),
                      ),
                      borderSide: BorderSide(
                        width: 0.5,
                        color: Theme.of(context).colorScheme.surfaceDim,
                      ),
                    )
                  : InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget? prefix(BuildContext context) {
    if (widget.prefixWidget != null) {
      return widget.prefixWidget!;
    }
    if (widget.type == AppTextFieldType.currency) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          widget.currencyCode,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      );
    }
    if (widget.type == AppTextFieldType.search) {
      return Icon(
        Icons.search,
        color: Theme.of(context).colorScheme.primary,
      );
    }
    return null;
  }

  Widget? suffix(BuildContext context) {
    if (widget.suffixWidget != null) {
      return widget.suffixWidget!;
    }
    if (widget.type == AppTextFieldType.search) {
      return textEditingController.text.isNotEmpty
          ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppIconButton(
                icon: Icons.clear_rounded,
                padding: EdgeInsets.zero,
                onTap: () {
                  textEditingController.clear();
                  if (widget.onTapClearButton != null) {
                    widget.onTapClearButton!();
                  }
                  setState(() {});
                },
              ),
            )
          : null;
    }
    return null;
  }
}
