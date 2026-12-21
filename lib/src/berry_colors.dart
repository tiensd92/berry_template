part of 'berry_theme.dart';

class BerryColors extends ThemeExtension<BerryColors> {
  final Color? secondry50;
  final Color? secondary600;
  final Color? bgFrameBG;
  final Color? bgBackground;
  final Color? primary;
  final Color? bgCardBG;
  final Color? textSecondary;
  final Color? bgTextboxBG;
  final Color? textHeading;
  final Color? textCaption;
  final Color? textPrimary;
  final Color? border;

  static final Color secondary800 = Color(0xFF4527A0);
  static final Color white0 = Color(0xFFFFFFFF);
  static final Color blue500 = Color(0xFF2196F3);
  static final Color deepPurple500 = Color(0xFF673AB7);
  static final Color primary500 = Color(0xFF2196F3);
  static final Color danger300 = Color(0xFFC62828);
  static final Color blue50 = Color(0xFFE3F2FD);
  static final Color dangerA100 = Color(0xFFFBE9E7);
  static final Color dangerA300 = Color(0xFFD84315);
  static final Color successA50 = Color(0xFFB9F6CA);
  static final Color successA700 = Color(0xFF00C853);
  static final Color warningA500 = Color(0xFFFFC107);
  static final Color warningA50 = Color(0xFFFFF8E1);
  static final Color grey100 = Color(0xFFF5F5F5);
  static final Color grey600 = Color(0xFF757575);
  static final Color deepPurple800 = Color(0xFF4527A0);
  static final Color blue800 = Color(0xFF1565C0);
  static final Color deepPurple50 = Color(0xFFEDE7F6);
  static final Color light800 = Color(0xFF121926);
  static final Color light500 = Color(0xFF4B5565);
  static final Color deepPurple200 = Color(0xFFB39DDB);
  static final Color deepPurple600 = Color(0xFF5E35B1);
  static final Color blue600 = Color(0xFF1E88E5);
  static final Color blue200 = Color(0xFF90CAF9);
  static final Color grey500 = Color(0xFF9E9E9E);
  static final Color secondary500 = Color(0xFF673AB7);

  BerryColors({
    this.secondry50,
    this.secondary600,
    this.bgFrameBG,
    this.bgBackground,
    this.primary,
    this.bgCardBG,
    this.textSecondary,
    this.bgTextboxBG,
    this.textHeading,
    this.textCaption,
    this.textPrimary,
    this.border,
  });

  @override
  BerryColors lerp(ThemeExtension<BerryColors>? other, double t) {
    if (other is! BerryColors) {
      return this;
    }

    return BerryColors(
      secondry50: Color.lerp(secondry50, other.secondry50, t),
      secondary600: Color.lerp(secondary600, other.secondary600, t),
      bgFrameBG: Color.lerp(bgFrameBG, other.bgFrameBG, t),
      bgBackground: Color.lerp(bgBackground, other.bgBackground, t),
      primary: Color.lerp(primary, other.primary, t),
      bgCardBG: Color.lerp(bgCardBG, other.bgCardBG, t),
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t),
      bgTextboxBG: Color.lerp(bgTextboxBG, other.bgTextboxBG, t),
      textHeading: Color.lerp(textHeading, other.textHeading, t),
      textCaption: Color.lerp(textCaption, other.textCaption, t),
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t),
      border: Color.lerp(border, other.border, t),
    );
  }

  @override
  ThemeExtension<BerryColors> copyWith({
    Color? secondry50,
    Color? secondary600,
    Color? bgFrameBG,
    Color? bgBackground,
    Color? primary,
    Color? bgCardBG,
    Color? textSecondary,
    Color? bgTextboxBG,
    Color? textHeading,
    Color? textCaption,
    Color? secondary500,
    Color? textPrimary,
    Color? deepPurple500,
    Color? border,
  }) {
    return BerryColors(
      secondry50: secondry50 ?? this.secondry50,
      secondary600: secondary600 ?? this.secondary600,
      bgFrameBG: bgFrameBG ?? this.bgFrameBG,
      bgBackground: bgBackground ?? this.bgBackground,
      primary: primary ?? this.primary,
      bgCardBG: bgCardBG ?? this.bgCardBG,
      textSecondary: textSecondary ?? this.textSecondary,
      bgTextboxBG: bgTextboxBG ?? this.bgTextboxBG,
      textHeading: textHeading ?? this.textHeading,
      textCaption: textCaption ?? this.textCaption,
      textPrimary: textPrimary ?? this.textPrimary,
      border: border ?? this.border,
    );
  }

  factory BerryColors.light() => BerryColors(
    secondry50: Color(0xFFEDE7F6),
    secondary600: Color(0xFF5E35B1),
    bgFrameBG: Color(0xFFFFFFFF),
    bgBackground: Color(0xFFEEF2F6),
    primary: Color(0xFFE3F2FD),
    bgCardBG: Color(0xFFFFFFFF),
    textSecondary: Color(0xFF4B5565),
    bgTextboxBG: Color(0xFFF8FAFC),
    textHeading: Color(0xFF121926),
    textCaption: Color(0xFF697586),
    textPrimary: Color(0xFF364152),
    border: Color(0x33E3E8EF),
  );

  factory BerryColors.dark() => BerryColors(
    secondry50: Color(0xFF29314F),
    secondary600: Color(0xFF651FFF),
    bgFrameBG: Color(0xFF111936),
    bgBackground: Color(0xFF1A223F),
    primary: Color(0xFF29314F),
    bgCardBG: Color(0xFF212946),
    textSecondary: Color(0xFFBDC8F0),
    bgTextboxBG: Color(0xFF1A223F),
    textHeading: Color(0xFFD7DCEC),
    textCaption: Color(0xFFBDC8F0),
    textPrimary: Color(0xFFD7DCEC),
    border: Color(0x33BDC8F0),
  );

  Color? find(BerryColor? color) {
    if (color == null) return null;
    switch (color) {
      case .secondry50:
        return secondry50;
      case .secondary600:
        return secondary600;
      case .bgFrameBG:
        return bgFrameBG;
      case .bgBackground:
        return bgBackground;
      case .primary:
        return primary;
      case .bgCardBG:
        return bgCardBG;
      case .secondary800:
        return secondary800;
      case .textSecondary:
        return textSecondary;
      case .bgTextboxBG:
        return bgTextboxBG;
      case .textHeading:
        return textHeading;
      case .textCaption:
        return textCaption;
      case .secondary500:
        return secondary500;
      case .white0:
        return white0;
      case .blue500:
        return blue500;
      case .textPrimary:
        return textPrimary;
      case .deepPurple500:
        return deepPurple500;
      case .border:
        return border;
      case .primary500:
        return primary500;
      case .danger300:
        return danger300;
      case .blue50:
        return blue50;
      case .dangerA100:
        return dangerA100;
      case .dangerA300:
        return dangerA300;
      case .successA50:
        return successA50;
      case .successA700:
        return successA700;
      case .warningA50:
        return warningA50;
      case .warningA500:
        return warningA500;
      case .grey100:
        return grey100;
      case .grey600:
        return grey600;
      case .deepPurple800:
        return deepPurple800;
      case .blue800:
        return blue800;
      case .deepPurple50:
        return deepPurple50;
      case .light800:
        return light800;
      case .light500:
        return light500;
      case .deepPurple200:
        return deepPurple200;
      case .blue600:
        return blue600;
      case .blue200:
        return blue200;
      case .deepPurple600:
        return deepPurple600;
      case .grey500:
        return grey500;
    }
  }
}

extension BerryColorsExt on BuildContext {
  BerryColors? get colors => Theme.of(this).extension<BerryColors>();

  Color? findColor(BerryColor color) => colors?.find(color);
}

enum BerryColor {
  secondry50,
  secondary600,
  bgFrameBG,
  bgBackground,
  primary,
  bgCardBG,
  secondary800,
  textSecondary,
  bgTextboxBG,
  textHeading,
  textCaption,
  secondary500,
  white0,
  blue500,
  textPrimary,
  deepPurple50,
  deepPurple500,
  border,
  primary500,
  danger300,
  blue50,
  dangerA100,
  dangerA300,
  successA50,
  successA700,
  warningA50,
  warningA500,
  grey100,
  grey600,
  deepPurple800,
  blue800,
  light800,
  light500,
  deepPurple200,
  deepPurple600,
  blue600,
  blue200,
  grey500,
}
