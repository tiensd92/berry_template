part of 'berry_theme.dart';

/// Semantic theme color tokens adapting across Light and Dark modes.
class BerryColors extends ThemeExtension<BerryColors> {
  final Color shellBg;
  final Color canvasBg;
  final Color cardBg;
  final Color elevatedBg;
  final Color inputBg;
  final Color border;

  final Color primary;
  final Color primaryLight;
  final Color primaryDark;
  final Color secondary;
  final Color secondaryLight;
  final Color secondaryAccent;

  final Color textHeading;
  final Color textPrimary;
  final Color textSecondary;
  final Color textCaption;
  final Color onPrimary;

  final Color successBg;
  final Color successFg;
  final Color warningBg;
  final Color warningFg;
  final Color errorBg;
  final Color errorFg;
  final Color infoBg;
  final Color infoFg;
  final Color neutralBg;
  final Color neutralFg;

  const BerryColors({
    required this.shellBg,
    required this.canvasBg,
    required this.cardBg,
    required this.elevatedBg,
    required this.inputBg,
    required this.border,
    required this.primary,
    required this.primaryLight,
    required this.primaryDark,
    required this.secondary,
    required this.secondaryLight,
    required this.secondaryAccent,
    required this.textHeading,
    required this.textPrimary,
    required this.textSecondary,
    required this.textCaption,
    required this.onPrimary,
    required this.successBg,
    required this.successFg,
    required this.warningBg,
    required this.warningFg,
    required this.errorBg,
    required this.errorFg,
    required this.infoBg,
    required this.infoFg,
    required this.neutralBg,
    required this.neutralFg,
  });

  factory BerryColors.light() => const BerryColors(
    shellBg: BerryPalette.white,
    canvasBg: BerryPalette.slate100,
    cardBg: BerryPalette.white,
    elevatedBg: BerryPalette.slate50,
    inputBg: BerryPalette.slate50,
    border: BerryPalette.slate200,
    primary: BerryPalette.blue500,
    primaryLight: BerryPalette.blue50,
    primaryDark: BerryPalette.blue800,
    secondary: BerryPalette.deepPurple500,
    secondaryLight: BerryPalette.deepPurple50,
    secondaryAccent: BerryPalette.deepPurple600,
    textHeading: BerryPalette.slate900,
    textPrimary: BerryPalette.slate700,
    textSecondary: BerryPalette.slate600,
    textCaption: BerryPalette.slate500,
    onPrimary: BerryPalette.white,
    successBg: BerryPalette.greenA100,
    successFg: BerryPalette.greenA700,
    warningBg: BerryPalette.amber50,
    warningFg: BerryPalette.amber500,
    errorBg: BerryPalette.deepOrange50,
    errorFg: BerryPalette.deepOrange800,
    infoBg: BerryPalette.blue50,
    infoFg: BerryPalette.blue500,
    neutralBg: BerryPalette.grey100,
    neutralFg: BerryPalette.grey600,
  );

  factory BerryColors.dark() => const BerryColors(
    shellBg: BerryPalette.darkShell,
    canvasBg: BerryPalette.darkCanvas,
    cardBg: BerryPalette.darkCard,
    elevatedBg: BerryPalette.darkElevated,
    inputBg: BerryPalette.darkCanvas,
    border: BerryPalette.darkBorder,
    primary: BerryPalette.blue500,
    primaryLight: BerryPalette.darkElevated,
    primaryDark: BerryPalette.blue200,
    secondary: BerryPalette.deepPurple500,
    secondaryLight: BerryPalette.darkElevated,
    secondaryAccent: BerryPalette.deepPurpleAccent,
    textHeading: BerryPalette.darkTextTitle,
    textPrimary: BerryPalette.darkTextTitle,
    textSecondary: BerryPalette.darkTextBody,
    textCaption: BerryPalette.darkTextBody,
    onPrimary: BerryPalette.white,
    successBg: BerryPalette.darkSuccessBg,
    successFg: BerryPalette.greenA200,
    warningBg: BerryPalette.darkWarningBg,
    warningFg: BerryPalette.amberA100,
    errorBg: BerryPalette.darkErrorBg,
    errorFg: BerryPalette.deepOrange200,
    infoBg: BerryPalette.darkInfoBg,
    infoFg: BerryPalette.blue200,
    neutralBg: BerryPalette.darkElevated,
    neutralFg: BerryPalette.darkTextBody,
  );

  @override
  BerryColors copyWith({
    Color? shellBg,
    Color? canvasBg,
    Color? cardBg,
    Color? elevatedBg,
    Color? inputBg,
    Color? border,
    Color? primary,
    Color? primaryLight,
    Color? primaryDark,
    Color? secondary,
    Color? secondaryLight,
    Color? secondaryAccent,
    Color? textHeading,
    Color? textPrimary,
    Color? textSecondary,
    Color? textCaption,
    Color? onPrimary,
    Color? successBg,
    Color? successFg,
    Color? warningBg,
    Color? warningFg,
    Color? errorBg,
    Color? errorFg,
    Color? infoBg,
    Color? infoFg,
    Color? neutralBg,
    Color? neutralFg,
  }) {
    return BerryColors(
      shellBg: shellBg ?? this.shellBg,
      canvasBg: canvasBg ?? this.canvasBg,
      cardBg: cardBg ?? this.cardBg,
      elevatedBg: elevatedBg ?? this.elevatedBg,
      inputBg: inputBg ?? this.inputBg,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      primaryLight: primaryLight ?? this.primaryLight,
      primaryDark: primaryDark ?? this.primaryDark,
      secondary: secondary ?? this.secondary,
      secondaryLight: secondaryLight ?? this.secondaryLight,
      secondaryAccent: secondaryAccent ?? this.secondaryAccent,
      textHeading: textHeading ?? this.textHeading,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textCaption: textCaption ?? this.textCaption,
      onPrimary: onPrimary ?? this.onPrimary,
      successBg: successBg ?? this.successBg,
      successFg: successFg ?? this.successFg,
      warningBg: warningBg ?? this.warningBg,
      warningFg: warningFg ?? this.warningFg,
      errorBg: errorBg ?? this.errorBg,
      errorFg: errorFg ?? this.errorFg,
      infoBg: infoBg ?? this.infoBg,
      infoFg: infoFg ?? this.infoFg,
      neutralBg: neutralBg ?? this.neutralBg,
      neutralFg: neutralFg ?? this.neutralFg,
    );
  }

  @override
  BerryColors lerp(ThemeExtension<BerryColors>? other, double t) {
    if (other is! BerryColors) {
      return this;
    }

    return BerryColors(
      shellBg: Color.lerp(shellBg, other.shellBg, t) ?? shellBg,
      canvasBg: Color.lerp(canvasBg, other.canvasBg, t) ?? canvasBg,
      cardBg: Color.lerp(cardBg, other.cardBg, t) ?? cardBg,
      elevatedBg: Color.lerp(elevatedBg, other.elevatedBg, t) ?? elevatedBg,
      inputBg: Color.lerp(inputBg, other.inputBg, t) ?? inputBg,
      border: Color.lerp(border, other.border, t) ?? border,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primaryLight:
          Color.lerp(primaryLight, other.primaryLight, t) ?? primaryLight,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t) ?? primaryDark,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      secondaryLight:
          Color.lerp(secondaryLight, other.secondaryLight, t) ?? secondaryLight,
      secondaryAccent:
          Color.lerp(secondaryAccent, other.secondaryAccent, t) ??
          secondaryAccent,
      textHeading: Color.lerp(textHeading, other.textHeading, t) ?? textHeading,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textCaption: Color.lerp(textCaption, other.textCaption, t) ?? textCaption,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      successBg: Color.lerp(successBg, other.successBg, t) ?? successBg,
      successFg: Color.lerp(successFg, other.successFg, t) ?? successFg,
      warningBg: Color.lerp(warningBg, other.warningBg, t) ?? warningBg,
      warningFg: Color.lerp(warningFg, other.warningFg, t) ?? warningFg,
      errorBg: Color.lerp(errorBg, other.errorBg, t) ?? errorBg,
      errorFg: Color.lerp(errorFg, other.errorFg, t) ?? errorFg,
      infoBg: Color.lerp(infoBg, other.infoBg, t) ?? infoBg,
      infoFg: Color.lerp(infoFg, other.infoFg, t) ?? infoFg,
      neutralBg: Color.lerp(neutralBg, other.neutralBg, t) ?? neutralBg,
      neutralFg: Color.lerp(neutralFg, other.neutralFg, t) ?? neutralFg,
    );
  }

  Color find(BerryColor color) {
    return switch (color) {
      .shellBg => shellBg,
      .canvasBg => canvasBg,
      .cardBg => cardBg,
      .elevatedBg => elevatedBg,
      .inputBg => inputBg,
      .border => border,
      .primary => primary,
      .primaryLight => primaryLight,
      .primaryDark => primaryDark,
      .secondary => secondary,
      .secondaryLight => secondaryLight,
      .secondaryAccent => secondaryAccent,
      .textHeading => textHeading,
      .textPrimary => textPrimary,
      .textSecondary => textSecondary,
      .textCaption => textCaption,
      .onPrimary => onPrimary,
      .successBg => successBg,
      .successFg => successFg,
      .warningBg => warningBg,
      .warningFg => warningFg,
      .errorBg => errorBg,
      .errorFg => errorFg,
      .infoBg => infoBg,
      .infoFg => infoFg,
      .neutralBg => neutralBg,
      .neutralFg => neutralFg,
      .white => BerryPalette.white,
      .blue50 => BerryPalette.blue50,
      .blue200 => BerryPalette.blue200,
      .blue500 => BerryPalette.blue500,
      .blue600 => BerryPalette.blue600,
      .blue800 => BerryPalette.blue800,
      .deepPurple50 => BerryPalette.deepPurple50,
      .deepPurple200 => BerryPalette.deepPurple200,
      .deepPurple500 => BerryPalette.deepPurple500,
      .deepPurple600 => BerryPalette.deepPurple600,
      .deepPurple800 => BerryPalette.deepPurple800,
    };
  }
}

extension BerryColorsExt on BuildContext {
  BerryColors get colors =>
      Theme.of(this).extension<BerryColors>() ?? BerryColors.light();

  Color color(BerryColor token) => colors.find(token);

  Color findColor(BerryColor token) => colors.find(token);
}

enum BerryColor {
  shellBg,
  canvasBg,
  cardBg,
  elevatedBg,
  inputBg,
  border,
  primary,
  primaryLight,
  primaryDark,
  secondary,
  secondaryLight,
  secondaryAccent,
  textHeading,
  textPrimary,
  textSecondary,
  textCaption,
  onPrimary,
  successBg,
  successFg,
  warningBg,
  warningFg,
  errorBg,
  errorFg,
  infoBg,
  infoFg,
  neutralBg,
  neutralFg,
  white,
  blue50,
  blue200,
  blue500,
  blue600,
  blue800,
  deepPurple50,
  deepPurple200,
  deepPurple500,
  deepPurple600,
  deepPurple800,
}
