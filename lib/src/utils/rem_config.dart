class RemConfig {
  static double figmaBaseSize = 16.0;
  static double targetWebBaseSize = 20.0;
}

extension TypographyExtension on num {
  double get toRem {
    double remRatio = this / RemConfig.figmaBaseSize;
    return remRatio * RemConfig.targetWebBaseSize;
  }

  double toLineHeight(num figmaFontSize) {
    if (figmaFontSize <= 0) {
      return 1.2;
    }

    return this / figmaFontSize;
  }
}
