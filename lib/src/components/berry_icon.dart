import 'package:material_ui/material_ui.dart';

import '../berry_theme.dart';
import '../resources/resources.dart';

enum _BerrySvgAsset {
  search,
  arrowDown,
  add,
  close,
  delete,
  edit,
  view,
  home,
  filter,
  logout,
}

class BerryIcon extends StatelessWidget {
  final Widget? icon;
  final IconData? _iconData;
  final _BerrySvgAsset? _svgAsset;
  final double? size;
  final BerryColor? color;

  const BerryIcon(this.icon, {super.key, this.size, this.color})
    : _iconData = null,
      _svgAsset = null;

  const BerryIcon._material(this._iconData, {super.key, this.size, this.color})
    : icon = null,
      _svgAsset = null;

  const BerryIcon._svg(this._svgAsset, {super.key, this.size, this.color})
    : icon = null,
      _iconData = null;

  const BerryIcon.search({Key? key, double? size = 17, BerryColor? color})
    : this._svg(_BerrySvgAsset.search, key: key, size: size, color: color);

  const BerryIcon.arrowDown({Key? key, double? size = 14, BerryColor? color})
    : this._svg(_BerrySvgAsset.arrowDown, key: key, size: size, color: color);

  const BerryIcon.add({Key? key, double? size = 16, BerryColor? color})
    : this._svg(_BerrySvgAsset.add, key: key, size: size, color: color);

  const BerryIcon.close({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.close, key: key, size: size, color: color);

  const BerryIcon.delete({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.delete, key: key, size: size, color: color);

  const BerryIcon.edit({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.edit, key: key, size: size, color: color);

  const BerryIcon.view({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.view, key: key, size: size, color: color);

  const BerryIcon.home({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.home, key: key, size: size, color: color);

  const BerryIcon.filter({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.filter, key: key, size: size, color: color);

  const BerryIcon.logout({Key? key, double? size = 18, BerryColor? color})
    : this._svg(_BerrySvgAsset.logout, key: key, size: size, color: color);

  const BerryIcon.clear({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.clear, key: key, size: size, color: color);

  const BerryIcon.refresh({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.refresh, key: key, size: size, color: color);

  const BerryIcon.deleteSweep({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.delete_sweep, key: key, size: size, color: color);

  const BerryIcon.cleaning({Key? key, double? size = 18, BerryColor? color})
    : this._material(
        Icons.cleaning_services,
        key: key,
        size: size,
        color: color,
      );

  const BerryIcon.arrowDropDown({
    Key? key,
    double? size = 18,
    BerryColor? color,
  }) : this._material(
         Icons.arrow_drop_down,
         key: key,
         size: size,
         color: color,
       );

  const BerryIcon.showChart({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.show_chart, key: key, size: size, color: color);

  const BerryIcon.replay({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.replay, key: key, size: size, color: color);

  const BerryIcon.uploadFile({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.upload_file, key: key, size: size, color: color);

  const BerryIcon.image({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.image, key: key, size: size, color: color);

  const BerryIcon.menuBook({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.menu_book, key: key, size: size, color: color);

  const BerryIcon.brokenImage({Key? key, double? size = 28, BerryColor? color})
    : this._material(Icons.broken_image, key: key, size: size, color: color);

  const BerryIcon.notifications({
    Key? key,
    double? size = 22,
    BerryColor? color,
  }) : this._material(
         Icons.notifications_active_outlined,
         key: key,
         size: size,
         color: color,
       );

  const BerryIcon.listAlt({Key? key, double? size = 18, BerryColor? color})
    : this._material(Icons.list_alt, key: key, size: size, color: color);

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color == null ? null : context.findColor(color!);

    if (_iconData != null) {
      return Icon(
        _iconData,
        size: size,
        color: resolvedColor ?? IconTheme.of(context).color,
      );
    }

    if (_svgAsset != null) {
      final effectiveColor = resolvedColor ?? IconTheme.of(context).color;
      final filter = effectiveColor == null
          ? null
          : ColorFilter.mode(effectiveColor, BlendMode.srcIn);
      final svg = switch (_svgAsset) {
        _BerrySvgAsset.search => Assets.icons.search.svg(colorFilter: filter),
        _BerrySvgAsset.arrowDown => Assets.icons.arrowDown.svg(
          colorFilter: filter,
        ),
        _BerrySvgAsset.add => Assets.icons.add.svg(colorFilter: filter),
        _BerrySvgAsset.close => Assets.icons.close.svg(colorFilter: filter),
        _BerrySvgAsset.delete => Assets.icons.delete.svg(colorFilter: filter),
        _BerrySvgAsset.edit => Assets.icons.edit.svg(colorFilter: filter),
        _BerrySvgAsset.view => Assets.icons.view.svg(colorFilter: filter),
        _BerrySvgAsset.home => Assets.icons.home.svg(colorFilter: filter),
        _BerrySvgAsset.filter => Assets.icons.filter.svg(colorFilter: filter),
        _BerrySvgAsset.logout => Assets.icons.logout.svg(colorFilter: filter),
      };
      return SizedBox.square(dimension: size, child: svg);
    }

    return SizedBox.square(dimension: size, child: icon);
  }
}
