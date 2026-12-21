import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryBox extends StatelessWidget {
  final Widget child;

  const BerryBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors?.bgTextboxBG,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors?.border ?? Colors.transparent),
      ),
      child: child,
    );
  }
}
