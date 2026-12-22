import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';
import '../utils/utils.dart';
import 'berry_icon_button.dart';
import 'berry_text.dart';
import 'berry_text_button.dart';
import 'spa_link.dart';

class BerryBreadCrumb extends StatelessWidget {
  final String title;
  final Map<String, VoidCallback?> breadcrumbs;
  final Map<String, String?>? links;
  final VoidCallback? goHome;
  final String? homePath;

  const BerryBreadCrumb({
    super.key,
    required this.title,
    this.breadcrumbs = const {},
    this.links,
    this.goHome,
    this.homePath,
  });

  @override
  Widget build(BuildContext context) {
    final homeBtn = homePath != null && homePath!.isNotEmpty
        ? SpaLink(
            path: homePath!,
            onNavigate: goHome,
            builder: (context, handleTap) =>
                BerryIconButton.home(onPressed: handleTap),
          )
        : BerryIconButton.home(onPressed: goHome);

    final breadCrumbs = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        homeBtn,
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: _buildBreadCrumbs(context),
        ),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardBg,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(vertical: 10.5, horizontal: 16),
      child: context.isMobile
          ? Column(
              crossAxisAlignment: .end,
              children: [
                Align(
                  alignment: .centerLeft,
                  child: BerryText.h4Bold(title, color: .textHeading),
                ),
                breadCrumbs,
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: BerryText.h4Bold(title, color: .textHeading)),
                breadCrumbs,
              ],
            ),
    );
  }

  List<Widget> _buildBreadCrumbs(BuildContext context) {
    if (breadcrumbs.isEmpty == true) {
      return [];
    }

    final labels = breadcrumbs.entries.map<Widget>((entry) {
      if (entry.value != null) {
        final path = links?[entry.key];
        Widget button = ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 200),
          child: BerryTextButton(
            entry.key,
            maxlines: 1,
            style: BerryTextStyles.mediumH6(
              color: context.findColor(.textHeading),
              fontWeight: .bold,
            ),
            onPressed: entry.value,
          ),
        );

        if (path != null && path.isNotEmpty) {
          return SpaLink(
            path: path,
            onNavigate: entry.value,
            builder: (context, handleTap) => ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 200),
              child: BerryTextButton(
                entry.key,
                maxlines: 1,
                style: BerryTextStyles.mediumH6(
                  color: context.findColor(.textHeading),
                  fontWeight: .bold,
                ),
                onPressed: handleTap,
              ),
            ),
          );
        }

        return button;
      } else {
        return ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 200),
          child: BerryText.mediumH6(
            entry.key,
            color: .textSecondary,
            maxLines: 1,
          ),
        );
      }
    }).toList();

    return [
      for (final label in labels) ...[
        if (labels.indexOf(label) > 0)
          Assets.icons.breadcrumbSeparator.svg(
            colorFilter: ColorFilter.mode(
              context.findColor(.textSecondary),
              BlendMode.srcIn,
            ),
          ),
        label,
      ],
    ];
  }
}
