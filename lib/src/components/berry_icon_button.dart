import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';

class BerryIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget icon;
  final double iconSize;
  final double size;
  final BerryColor? backgroundColor;
  final BerryColor? focusColor;
  final String? tooltip;

  const BerryIconButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.iconSize = 14,
    this.size = 32,
    this.focusColor,
    this.backgroundColor,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final button = IconButton(
      onPressed: onPressed,
      constraints: BoxConstraints(maxHeight: size, maxWidth: size),
      icon: Center(
        child: SizedBox.square(dimension: iconSize, child: icon),
      ),
      padding: EdgeInsets.zero,
      iconSize: size,
      focusColor: focusColor == null
          ? null
          : context.findColor(focusColor!).withValues(alpha: .2),
      hoverColor: focusColor == null
          ? null
          : context.findColor(focusColor!).withValues(alpha: .2),
      splashColor: focusColor == null
          ? null
          : context.findColor(focusColor!).withValues(alpha: .2),
      style: backgroundColor == null
          ? null
          : ButtonStyle(
              shape: WidgetStatePropertyAll(CircleBorder()),
              backgroundColor: WidgetStatePropertyAll(
                context.findColor(backgroundColor!),
              ),
            ),
    );

    if (tooltip != null && tooltip!.isNotEmpty) {
      return Tooltip(message: tooltip!, child: button);
    }

    return button;
  }

  factory BerryIconButton.add({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 14,
    double size = 32,
  }) {
    return BerryIconButton(
      icon: Assets.icons.add.svg(),
      onPressed: onPressed,
      key: key,
      iconSize: iconSize,
      size: size,
    );
  }

  factory BerryIconButton.loading({
    Key? key,
    double iconSize = 14,
    double size = 32,
  }) {
    return BerryIconButton(
      icon: CircularProgressIndicator(color: Colors.white, strokeWidth: 1),
      key: key,
      iconSize: iconSize,
      size: size,
      backgroundColor: .primary,
    );
  }

  factory BerryIconButton.filter({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
    BuildContext? context,
  }) {
    return BerryIconButton(
      icon: Assets.icons.filter.svg(
        colorFilter: context == null
            ? null
            : ColorFilter.mode(context.colors.textCaption, BlendMode.srcIn),
      ),
      onPressed: onPressed,
      key: key,
      iconSize: iconSize,
      size: size,
    );
  }

  factory BerryIconButton.editFloating({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 14,
    double size = 32,
  }) {
    return BerryIconButton(
      key: key,
      icon: Assets.icons.edit.svg(
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
      onPressed: onPressed,
      iconSize: iconSize,
      size: size,
      backgroundColor: .primary,
    );
  }

  factory BerryIconButton.edit({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
  }) {
    return BerryIconButton(
      key: key,
      icon: Assets.icons.edit.svg(),
      onPressed: onPressed,
      iconSize: iconSize,
      size: size,
      focusColor: .secondary,
    );
  }

  factory BerryIconButton.delete({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Assets.icons.delete.svg(),
      iconSize: iconSize,
      size: size,
      focusColor: .errorFg,
    );
  }

  factory BerryIconButton.view({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Assets.icons.view.svg(),
      iconSize: iconSize,
      size: size,
      focusColor: .primary,
    );
  }

  factory BerryIconButton.home({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Assets.icons.home.svg(),
      iconSize: iconSize,
      size: size,
      focusColor: .secondaryAccent,
    );
  }

  factory BerryIconButton.nextPurple({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 16,
    double size = 22,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Assets.icons.arrowRight.svg(
        colorFilter: const ColorFilter.mode(
          BerryPalette.deepPurple600,
          BlendMode.srcIn,
        ),
      ),
      iconSize: iconSize,
      size: size,
      backgroundColor: .deepPurple200,
      focusColor: .deepPurple200,
    );
  }

  factory BerryIconButton.nextBlue({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 16,
    double size = 22,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Assets.icons.arrowRight.svg(
        colorFilter: const ColorFilter.mode(
          BerryPalette.blue600,
          BlendMode.srcIn,
        ),
      ),
      iconSize: iconSize,
      size: size,
      backgroundColor: .blue200,
      focusColor: .blue200,
    );
  }

  factory BerryIconButton.nextWhite({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 16,
    double size = 22,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Builder(
        builder: (context) => Assets.icons.arrowRight.svg(
          colorFilter: ColorFilter.mode(
            context.colors.textHeading,
            BlendMode.srcIn,
          ),
        ),
      ),
      iconSize: iconSize,
      size: size,
      backgroundColor: .neutralBg,
      focusColor: .neutralBg,
    );
  }

  factory BerryIconButton.down({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 10,
    double size = 24,
  }) {
    return BerryIconButton(
      key: key,
      onPressed: onPressed,
      icon: Builder(
        builder: (context) => Assets.icons.down.svg(
          colorFilter: ColorFilter.mode(
            context.colors.textSecondary,
            BlendMode.srcIn,
          ),
        ),
      ),
      iconSize: iconSize,
      size: size,
    );
  }

  factory BerryIconButton.close({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
    Color? color,
  }) {
    return BerryIconButton(
      key: key,
      icon: Assets.icons.close.svg(
        colorFilter: color == null
            ? null
            : ColorFilter.mode(color, BlendMode.srcIn),
      ),
      onPressed: onPressed,
      iconSize: iconSize,
      size: size,
      focusColor: .secondary,
    );
  }

  factory BerryIconButton.listAlt({
    Key? key,
    VoidCallback? onPressed,
    double iconSize = 18,
    double size = 32,
    Color? color,
  }) {
    return BerryIconButton(
      key: key,
      icon: Icon(
        Icons.list_alt,
        size: iconSize,
        color: color ?? BerryPalette.blue500,
      ),
      onPressed: onPressed,
      iconSize: iconSize,
      size: size,
      focusColor: .secondary,
    );
  }
}
