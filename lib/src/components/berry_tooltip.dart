import 'package:material_ui/material_ui.dart';

class BerryTooltip extends StatelessWidget {
  final String message;
  final Widget child;
  final bool? preferBelow;
  final Duration? waitDuration;

  const BerryTooltip({
    super.key,
    required this.message,
    required this.child,
    this.preferBelow,
    this.waitDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      preferBelow: preferBelow,
      waitDuration: waitDuration,
      child: child,
    );
  }
}
