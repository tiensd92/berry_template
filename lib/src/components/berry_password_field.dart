import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import 'berry_text_field.dart';

class BerryPasswordField extends StatefulWidget {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;

  const BerryPasswordField({
    super.key,
    this.label,
    this.hintText,
    this.controller,
  });

  @override
  State<BerryPasswordField> createState() => _BerryPasswordFieldState();
}

class _BerryPasswordFieldState extends State<BerryPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BerryTextField(
      label: widget.label,
      hintText: widget.hintText,
      controller: widget.controller,
      obscureText: _obscureText,
      maxLines: 1,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility_off : Icons.visibility,
          color: colors?.textSecondary,
          size: 20,
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
      ),
    );
  }
}
