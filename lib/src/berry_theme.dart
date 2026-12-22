import 'package:material_ui/material_ui.dart';

import 'utils/utils.dart';

part 'berry_palette.dart';
part 'berry_tokens.dart';
part 'berry_colors.dart';
part 'berry_text_theme.dart';
part 'theme_extensions.dart';

class BerryTheme {
  static ThemeData _buildTheme({
    required Brightness brightness,
    required BerryColors colors,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryLight,
      onPrimaryContainer: colors.primaryDark,
      secondary: colors.secondary,
      onSecondary: colors.onPrimary,
      secondaryContainer: colors.secondaryLight,
      onSecondaryContainer: colors.secondaryAccent,
      surface: colors.cardBg,
      onSurface: colors.textPrimary,
      surfaceContainerLowest: colors.shellBg,
      surfaceContainerLow: colors.canvasBg,
      surfaceContainer: colors.cardBg,
      surfaceContainerHigh: colors.elevatedBg,
      surfaceContainerHighest: colors.elevatedBg,
      onSurfaceVariant: colors.textSecondary,
      error: colors.errorFg,
      onError:
          ThemeData.estimateBrightnessForColor(colors.errorFg) ==
              Brightness.light
          ? BerryPalette.slate900
          : colors.onPrimary,
      errorContainer: colors.errorBg,
      onErrorContainer: colors.errorFg,
      outline: colors.border,
      outlineVariant: colors.border,
    );

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(BerryRadii.lg),
      borderSide: BorderSide(color: colors.border, width: 1),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.canvasBg,
      canvasColor: colors.cardBg,
      cardColor: colors.cardBg,
      dividerColor: colors.border,
      hintColor: colors.textCaption,
      fontFamily: 'Roboto',
      package: 'berry_template',
      textTheme: BerryTextStyles.theme(colors.textPrimary),
      appBarTheme: AppBarTheme(
        toolbarHeight: 80,
        leadingWidth: BerryBreakpoints.sidebarWidth,
        backgroundColor: colors.shellBg,
        foregroundColor: colors.textHeading,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: colors.cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BerryRadii.lg),
          side: BorderSide(color: colors.border, width: 1),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BerryRadii.lg),
          side: BorderSide(color: colors.border, width: 1),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colors.cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BerryRadii.md),
          side: BorderSide(color: colors.border, width: 1),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: brightness == Brightness.dark
              ? BerryPalette.darkElevated
              : BerryPalette.slate900,
          borderRadius: BorderRadius.circular(BerryRadii.sm),
          border: Border.all(color: colors.border),
        ),
        textStyle: BerryTextStyles.bodySmRegular(color: BerryPalette.white),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.textCaption;
          }
          return BerryPalette.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return colors.border;
        }),
        trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return colors.primary;
            }
            return colors.elevatedBg;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return colors.onPrimary;
            }
            return colors.textPrimary;
          }),
          side: WidgetStatePropertyAll(BorderSide(color: colors.border)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(BerryRadii.md),
            ),
          ),
        ),
      ),
      dataTableTheme: DataTableThemeData(
        dividerThickness: 1,
        headingTextStyle: BerryTextStyles.bodySmMedium(
          color: colors.textHeading,
        ),
        dataTextStyle: BerryTextStyles.bodySmRegular(color: colors.textPrimary),
        headingRowHeight: 46,
        headingRowAlignment: MainAxisAlignment.start,
        columnSpacing: 16,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(BerryRadii.md),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: BerrySpacing.xl,
            vertical: BerrySpacing.md,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
        indent: 0,
        endIndent: 0,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(
          colors.textCaption.withValues(alpha: 0.4),
        ),
        radius: const Radius.circular(BerryRadii.pill),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.inputBg,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        border: inputBorder,
        enabledBorder: inputBorder,
        disabledBorder: inputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(BerryRadii.lg),
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(BerryRadii.lg),
          borderSide: BorderSide(color: colors.errorFg, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(BerryRadii.lg),
          borderSide: BorderSide(color: colors.errorFg, width: 1.5),
        ),
      ),
      extensions: [colors],
    );
  }

  static ThemeData get lightTheme =>
      _buildTheme(brightness: Brightness.light, colors: BerryColors.light());

  static ThemeData get darkTheme =>
      _buildTheme(brightness: Brightness.dark, colors: BerryColors.dark());
}
