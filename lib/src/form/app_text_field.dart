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
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? borderColor;
  final double borderWidth;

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
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    this.onChanged,
    this.onEditingComplete,
    this.onTapClearButton,
    this.inputFormatters,
    this.showCounter = false,
    this.showBorder = true,
    this.type = AppTextFieldType.general,
    this.currencyCode = 'Rp',
    this.borderRadius = 12.0,
    this.validator,
    this.onSaved,
    this.onSubmitted,
    this.focusNode,
    this.fillColor,
    this.borderColor,
    this.borderWidth = 1.5,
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
            onFieldSubmitted: widget.onSubmitted,
            validator: widget.validator,
            onSaved: widget.onSaved,
            focusNode: widget.focusNode,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            onTap: widget.onTap,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF0F2B3A),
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
              fillColor: widget.fillColor ?? Theme.of(context).colorScheme.surface,
              prefixIcon: prefix(context),
              suffixIcon: suffix(context),
              hintText: widget.hintText,
              hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: widget.fontSize,
                color: const Color(0xFF94A3B8),
              ),
              contentPadding: widget.contentPadding,
              focusedBorder: widget.showBorder
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(widget.borderRadius),
                      ),
                      borderSide: BorderSide(
                        width: widget.borderWidth,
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
                  width: widget.borderWidth,
                  color: const Color(0xFFE11D48),
                ),
              )
                  : InputBorder.none,
              errorBorder: widget.showBorder
                  ? OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(widget.borderRadius),
                ),
                borderSide: BorderSide(
                  width: widget.borderWidth,
                  color: const Color(0xFFE11D48),
                ),
              )
                  : InputBorder.none,
              enabledBorder: widget.showBorder
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(widget.borderRadius),
                      ),
                      borderSide: BorderSide(
                        width: widget.borderWidth,
                        color: widget.borderColor ?? const Color(0xFFDDE3EA),
                      ),
                    )
                  : InputBorder.none,
              disabledBorder: widget.showBorder
                  ? OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(widget.borderRadius),
                      ),
                      borderSide: BorderSide(
                        width: widget.borderWidth,
                        color: const Color(0xFFE2E8F0),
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
