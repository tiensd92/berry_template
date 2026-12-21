import 'package:material_ui/material_ui.dart';

import '../components/components.dart';

class BerryFormLayout extends StatelessWidget {
  final String title;
  final double minWidthToShowRight;
  final List<Widget> fields;
  final Widget? action;
  final Widget? topBar;

  const BerryFormLayout({
    super.key,
    required this.title,
    this.minWidthToShowRight = 900,
    required this.fields,
    this.action,
    this.topBar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: BerryText.h3Bold(title),
        ),
        Divider(height: 1),
        if (topBar != null)
          Padding(
            padding: EdgeInsets.only(top: 16, right: 20, left: 20),
            child: topBar,
          ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final showRight = constraints.maxWidth >= minWidthToShowRight;

              if (!showRight || fields.length == 1) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 20,
                  children: fields,
                );
              }

              final rows = <Widget>[];
              for (int i = 0; i < fields.length; i += 2) {
                rows.add(
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Expanded(child: fields[i]),
                      Expanded(
                        child: (i + 1 < fields.length)
                            ? fields[i + 1]
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 20,
                children: rows,
              );
            },
          ),
        ),
        if (action != null) Divider(height: 1),
        if (action != null) Padding(padding: EdgeInsets.all(20), child: action),
      ],
    );
  }
}
