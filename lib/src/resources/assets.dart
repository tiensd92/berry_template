import 'package:flutter/foundation.dart';

import 'assets.gen.dart';

extension AssetsExt on Assets {
  static SvgGenImage chevronRight(Brightness mode) => mode == .dark
      ? Assets.icons.dark.chevronRight
      : Assets.icons.light.chevronRight;
}
