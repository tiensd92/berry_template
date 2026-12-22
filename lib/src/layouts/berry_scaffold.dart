import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryScaffold extends StatelessWidget {
  final Widget? body;
  final PreferredSizeWidget? appBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final BerryColor? backgroundColor;

  const BerryScaffold({
    super.key,
    this.body,
    this.appBar,
    this.drawer,
    this.endDrawer,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor == null
          ? context.colors.canvasBg
          : context.findColor(backgroundColor!),
      appBar: appBar,
      drawer: drawer,
      endDrawer: endDrawer,
      body: body,
    );
  }
}
