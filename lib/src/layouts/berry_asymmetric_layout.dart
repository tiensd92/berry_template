import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';

class BerryAsymmetricLayout extends StatelessWidget {
  final Widget leftPart;
  final Widget? rightPart;
  final double minWidthToShowRight;

  const BerryAsymmetricLayout({
    super.key,
    required this.leftPart,
    this.rightPart,
    this.minWidthToShowRight = 900,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final colors = context.colors;
        final showRight = rightPart == null
            ? false
            : constraints.maxWidth >= minWidthToShowRight;

        if (!showRight) {
          return Container(
            color: colors.primaryLight,
            alignment: Alignment.center,
            child: leftPart,
          );
        }

        return Row(
          children: [
            Container(
              color: colors.primaryLight,
              alignment: Alignment.center,
              child: leftPart,
            ),
            Expanded(child: rightPart!),
          ],
        );
      },
    );
  }
}
