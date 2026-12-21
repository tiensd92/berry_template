// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/add.svg
  SvgGenImage get add => const SvgGenImage('assets/icons/add.svg');

  /// File path: assets/icons/arrow_down.svg
  SvgGenImage get arrowDown => const SvgGenImage('assets/icons/arrow_down.svg');

  /// File path: assets/icons/arrow_right.svg
  SvgGenImage get arrowRight =>
      const SvgGenImage('assets/icons/arrow_right.svg');

  /// File path: assets/icons/breadcrumb_separator.svg
  SvgGenImage get breadcrumbSeparator =>
      const SvgGenImage('assets/icons/breadcrumb_separator.svg');

  /// File path: assets/icons/checked.svg
  SvgGenImage get checked => const SvgGenImage('assets/icons/checked.svg');

  /// File path: assets/icons/close.svg
  SvgGenImage get close => const SvgGenImage('assets/icons/close.svg');

  /// Directory path: assets/icons/dark
  $AssetsIconsDarkGen get dark => const $AssetsIconsDarkGen();

  /// File path: assets/icons/delete.svg
  SvgGenImage get delete => const SvgGenImage('assets/icons/delete.svg');

  /// File path: assets/icons/down.svg
  SvgGenImage get down => const SvgGenImage('assets/icons/down.svg');

  /// File path: assets/icons/edit.svg
  SvgGenImage get edit => const SvgGenImage('assets/icons/edit.svg');

  /// File path: assets/icons/error.svg
  SvgGenImage get error => const SvgGenImage('assets/icons/error.svg');

  /// File path: assets/icons/filter.svg
  SvgGenImage get filter => const SvgGenImage('assets/icons/filter.svg');

  /// File path: assets/icons/home.svg
  SvgGenImage get home => const SvgGenImage('assets/icons/home.svg');

  /// File path: assets/icons/information.svg
  SvgGenImage get information =>
      const SvgGenImage('assets/icons/information.svg');

  /// Directory path: assets/icons/light
  $AssetsIconsLightGen get light => const $AssetsIconsLightGen();

  /// File path: assets/icons/logout.svg
  SvgGenImage get logout => const SvgGenImage('assets/icons/logout.svg');

  /// File path: assets/icons/navigation.svg
  SvgGenImage get navigation =>
      const SvgGenImage('assets/icons/navigation.svg');

  /// File path: assets/icons/pagination_left.svg
  SvgGenImage get paginationLeft =>
      const SvgGenImage('assets/icons/pagination_left.svg');

  /// File path: assets/icons/pagination_right.svg
  SvgGenImage get paginationRight =>
      const SvgGenImage('assets/icons/pagination_right.svg');

  /// File path: assets/icons/search.svg
  SvgGenImage get search => const SvgGenImage('assets/icons/search.svg');

  /// File path: assets/icons/success.svg
  SvgGenImage get success => const SvgGenImage('assets/icons/success.svg');

  /// File path: assets/icons/view.svg
  SvgGenImage get view => const SvgGenImage('assets/icons/view.svg');

  /// File path: assets/icons/warning.svg
  SvgGenImage get warning => const SvgGenImage('assets/icons/warning.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    add,
    arrowDown,
    arrowRight,
    breadcrumbSeparator,
    checked,
    close,
    delete,
    down,
    edit,
    error,
    filter,
    home,
    information,
    logout,
    navigation,
    paginationLeft,
    paginationRight,
    search,
    success,
    view,
    warning,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/bg_medium_card_blue.svg
  SvgGenImage get bgMediumCardBlue =>
      const SvgGenImage('assets/images/bg_medium_card_blue.svg');

  /// File path: assets/images/bg_medium_card_violet.svg
  SvgGenImage get bgMediumCardViolet =>
      const SvgGenImage('assets/images/bg_medium_card_violet.svg');

  /// File path: assets/images/bg_small_card_blue.svg
  SvgGenImage get bgSmallCardBlue =>
      const SvgGenImage('assets/images/bg_small_card_blue.svg');

  /// File path: assets/images/bg_small_card_white.svg
  SvgGenImage get bgSmallCardWhite =>
      const SvgGenImage('assets/images/bg_small_card_white.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    bgMediumCardBlue,
    bgMediumCardViolet,
    bgSmallCardBlue,
    bgSmallCardWhite,
  ];
}

class $AssetsIconsDarkGen {
  const $AssetsIconsDarkGen();

  /// File path: assets/icons/dark/chevron_right.svg
  SvgGenImage get chevronRight =>
      const SvgGenImage('assets/icons/dark/chevron_right.svg');

  /// List of all assets
  List<SvgGenImage> get values => [chevronRight];
}

class $AssetsIconsLightGen {
  const $AssetsIconsLightGen();

  /// File path: assets/icons/light/chevron_right.svg
  SvgGenImage get chevronRight =>
      const SvgGenImage('assets/icons/light/chevron_right.svg');

  /// List of all assets
  List<SvgGenImage> get values => [chevronRight];
}

abstract final class Assets {
  static const String package = 'berry_template';

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  static const String package = 'berry_template';

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    @Deprecated('Do not specify package for a generated library asset')
    String? package = package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => 'packages/berry_template/$_assetName';
}
