import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryTextField extends StatelessWidget {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final int? maxLines;
  final bool? enabled;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final void Function(String)? onFieldSubmitted;
  final String? errorText;
  final String? helperText;
  final TextInputAction? textInputAction;

  const BerryTextField({
    super.key,
    this.label,
    this.hintText,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.suffixIcon,
    this.prefixIcon,
    this.maxLines,
    this.enabled,
    this.onChanged,
    this.focusNode,
    this.onFieldSubmitted,
    this.errorText,
    this.helperText,
    this.textInputAction,
  });

  InputBorder? _getBorder(Color? color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: color ?? Colors.transparent, width: 1),
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textField = TextFormField(
      onChanged: onChanged,
      enabled: enabled,
      maxLines: maxLines,
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      focusNode: focusNode,
      onFieldSubmitted: onFieldSubmitted,
      textInputAction: textInputAction,
      textAlignVertical: label == null
          ? TextAlignVertical.center
          : TextAlignVertical.bottom,
      style: Theme.of(
        context,
      ).textTheme.bodyMdMedium.copyWith(color: colors.textHeading),
      decoration: (const InputDecoration())
          .applyDefaults(Theme.of(context).inputDecorationTheme)
          .copyWith(
            hintText: hintText,
            errorText: errorText,
            helperText: helperText,
            hintStyle: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.textCaption),
            labelStyle: Theme.of(
              context,
            ).textTheme.captionMedium.copyWith(color: colors.textSecondary),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            suffixIcon: suffixIcon == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(right: 16, left: 8),
                    child: suffixIcon,
                  ),
            prefixIcon: prefixIcon == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(left: 16, right: 8),
                    child: prefixIcon,
                  ),
            contentPadding: EdgeInsets.only(
              right: 16,
              left: 16,
              bottom: 14,
              top: label == null ? 14 : 34,
            ),
            border: _getBorder(colors.border),
            errorBorder: _getBorder(colors.errorFg),
            enabledBorder: _getBorder(colors.border),
            focusedBorder: _getBorder(colors.primary),
            disabledBorder: _getBorder(colors.border),
            focusedErrorBorder: _getBorder(colors.errorFg),
          ),
    );

    if (label == null) {
      return textField;
    }

    return Stack(
      children: [
        textField,
        Positioned(
          left: 19,
          top: 10,
          child: Text(
            label!,
            style: Theme.of(
              context,
            ).textTheme.captionMedium.copyWith(color: colors.textSecondary),
          ),
        ),
      ],
    );
  }
}
