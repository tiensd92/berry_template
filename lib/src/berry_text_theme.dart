part of 'berry_theme.dart';

class BerryTextStyles {
  static TextTheme theme(Color? color) => TextTheme(
    // H1 - Bold, 34/42
    headlineLarge: h1Bold(color: color),
    // H2 - Bold, 24/32
    headlineMedium: h2Bold(color: color),
    // H3 - Bold, 20/28
    headlineSmall: h3Bold(color: color),
    // H4 - Bold, 16/24
    titleLarge: h4Bold(color: color),
    // H5 - Bold, 14/20
    titleMedium: h5Bold(color: color),
    // Body-Lg - Medium, 16/24
    bodyLarge: bodyLgMedium(color: color),
    // Body-Md - Medium, 14/20
    bodyMedium: bodyMdMedium(color: color),
    // Body-Sm - Regular, 12/20
    bodySmall: bodySmRegular(color: color),
    // Caption - Bold, 10/16
    labelLarge: captionBold(color: color),
    // Caption - Medium, 10/16
    labelMedium: captionMedium(color: color),
    // Caption - Regular, 10/16
    labelSmall: captionRegular(color: color),
  );

  // H1 - Bold, 34/42
  static TextStyle h1Bold({Color? color}) => BerryTextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    color: color,
    lineHeight: 42,
  );

  // H1 - Black, 34/42
  static TextStyle h1Black({Color? color}) => BerryTextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w900,
    color: color,
    lineHeight: 42,
  );

  // H2 - Bold, 24/32
  static TextStyle h2Bold({Color? color}) => BerryTextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: color,
    lineHeight: 32,
  );

  // H2 - Black, 24/32
  static TextStyle h2Black({Color? color}) => BerryTextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w900,
    color: color,
    lineHeight: 32,
  );

  // H3 - Black, 20/28
  static TextStyle h3Black({Color? color}) => BerryTextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w900,
    color: color,
    lineHeight: 28,
  );

  // H3 - Bold, 20/28
  static TextStyle h3Bold({Color? color}) => BerryTextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: color,
    lineHeight: 28,
  );

  // H4 - Black, 16/24
  static TextStyle h4Black({Color? color}) => BerryTextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w900,
    color: color,
    lineHeight: 24,
  );

  // H4 - Bold, 16/24
  static TextStyle h4Bold({Color? color}) => BerryTextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: color,
    lineHeight: 24,
  );

  // H5 - Black, 14/20
  static TextStyle h5Black({Color? color}) => BerryTextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w900,
    color: color,
    lineHeight: 20,
  );

  // H5 - Bold, 14/20
  static TextStyle h5Bold({Color? color}) => BerryTextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: color,
    lineHeight: 20,
  );

  // Body-Lg - Medium, 16/24
  static TextStyle bodyLgMedium({Color? color}) => BerryTextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: color,
    lineHeight: 24,
  );

  // Body-Lg - Regular, 16/24
  static TextStyle bodyLgRegular({Color? color}) => BerryTextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: color,
    lineHeight: 24,
  );

  // Body-Md - Regular, 14/20
  static TextStyle bodyMdRegular({Color? color}) => BerryTextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: color,
    lineHeight: 20,
  );

  // Body-Md - Medium, 14/20
  static TextStyle bodyMdMedium({Color? color}) => BerryTextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: color,
    lineHeight: 20,
  );

  // Body-Sm - Regular, 12/20
  static TextStyle bodySmRegular({Color? color}) => BerryTextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: color,
    lineHeight: 20,
  );

  // Body-Sm - Medium, 12/20
  static TextStyle bodySmMedium({Color? color}) => BerryTextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: color,
    lineHeight: 20,
  );

  // Caption - Regular, 10/16
  static TextStyle captionRegular({Color? color}) => BerryTextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: color,
    lineHeight: 16,
  );

  // Caption - Medium, 10/16
  static TextStyle captionMedium({Color? color}) => BerryTextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: color,
    lineHeight: 16,
  );

  // Caption - Bold, 10/16
  static TextStyle captionBold({Color? color}) => BerryTextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: color,
    lineHeight: 16,
  );

  static TextStyle mediumH6({Color? color, FontWeight? fontWeight}) =>
      BerryTextStyle(
        fontSize: 12,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: color,
      );

  static TextStyle mediumH3({Color? color}) =>
      BerryTextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: color);

  static TextStyle regularH6({Color? color}) =>
      BerryTextStyle(fontSize: 12, lineHeight: 18, color: color);

  static TextStyle regularH5({Color? color}) =>
      BerryTextStyle(fontSize: 14, color: color);
}

extension BerryTextThemeExtension on TextTheme {
  TextStyle get bodyMdMedium =>
      BerryTextStyles.bodyMdMedium(color: bodyMedium?.color);

  TextStyle get captionMedium =>
      BerryTextStyles.captionMedium(color: labelMedium?.color);
}

class BerryTextStyle extends TextStyle {
  BerryTextStyle({
    double? fontSize,
    double? lineHeight,
    super.fontWeight,
    super.color,
    super.fontFamily,
    super.decoration,
    super.fontStyle,
    super.letterSpacing,
  }) : super(
         fontSize: fontSize?.toRem,
         height: fontSize == null ? null : lineHeight?.toLineHeight(fontSize),
       );
}
