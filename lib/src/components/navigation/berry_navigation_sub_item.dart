import 'package:material_ui/material_ui.dart';

import '../../berry_theme.dart';

class BerryNavigationSubItem extends StatefulWidget {
  final bool isActivated;
  final VoidCallback? onChange;
  final String label;

  const BerryNavigationSubItem({
    super.key,
    this.isActivated = false,
    this.onChange,
    required this.label,
  });

  @override
  State<BerryNavigationSubItem> createState() => _BerryNavigationSubItemState();
}

class _BerryNavigationSubItemState extends State<BerryNavigationSubItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isHighlighted = widget.isActivated || _isHovered;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.isActivated ? null : widget.onChange,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 14, bottom: 14, left: 43),
          decoration: isHighlighted
              ? BoxDecoration(
                  color: context.colors.secondaryLight,
                  borderRadius: BorderRadius.circular(12),
                )
              : null,
          child: Row(
            spacing: 12,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: context.findColor(.secondary),
                  shape: BoxShape.circle,
                ),
              ),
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
            ],
          ),
        ),
      ),
    );
  }
}
