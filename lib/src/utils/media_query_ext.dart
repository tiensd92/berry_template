import 'package:material_ui/material_ui.dart';

extension BuildContextExt on BuildContext {
  bool get isMobileScr => MediaQuery.sizeOf(this).width <= 500;
}
