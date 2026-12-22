import 'package:material_ui/material_ui.dart';

import '../../berry_theme.dart';
import '../../resources/resources.dart';

class BerryNavigationItem extends StatefulWidget {
  final Widget? icon;
  final Widget? activeIcon;
  final String label;
  final bool isActivated;
  final VoidCallback? onChange;
  final List<Widget>? subItems;

  const BerryNavigationItem({
    super.key,
    this.icon,
    this.activeIcon,
    required this.label,
    this.isActivated = false,
    this.onChange,
    this.subItems,
  });

  @override
  State<BerryNavigationItem> createState() => _BerryNavigationItemState();
}

class _BerryNavigationItemState extends State<BerryNavigationItem> {
  bool _isHovered = false;

  bool get hasSubs => widget.subItems?.isNotEmpty == true;

  @override
  Widget build(BuildContext context) {
    final isHighlighted = hasSubs
        ? _isHovered
        : widget.isActivated
        ? true
        : _isHovered;

    final rightIcon = (widget.icon != null && widget.activeIcon != null)
        ? (isHighlighted ? widget.activeIcon : widget.icon)
        : (widget.icon ?? widget.activeIcon);

    final child = Padding(
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        spacing: 12,
        children: [
          rightIcon == null
              ? SizedBox.shrink()
              : SizedBox.square(dimension: 24, child: rightIcon),
          Expanded(
            child: Text(
              widget.label,
              style: BerryTextStyle(
                fontSize: 14,
                lineHeight: 20,
                color: isHighlighted
                    ? context.colors.secondaryAccent
                    : context.colors.textPrimary,
              ),
            ),
          ),
          if (widget.subItems?.isNotEmpty == true)
            RotatedBox(
              quarterTurns: widget.isActivated ? 0 : 2,
              child: AssetsExt.chevronRight(
                MediaQuery.of(context).platformBrightness,
              ).svg(width: 24, height: 24),
            ),
        ],
      ),
    );

    return Column(
      spacing: 4,
      mainAxisSize: MainAxisSize.min,
      children: [
        MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: hasSubs
                ? widget.onChange
                : widget.isActivated
                ? null
                : widget.onChange,
            child: Container(
              decoration: isHighlighted
                  ? BoxDecoration(
                      color: context.colors.secondaryLight,
                      borderRadius: BorderRadius.circular(12),
                    )
                  : null,
              child: child,
            ),
          ),
        ),
        if (widget.subItems?.isNotEmpty == true && widget.isActivated)
          ...widget.subItems!,
      ],
    );
  }
}
