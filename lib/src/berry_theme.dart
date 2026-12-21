import 'package:material_ui/material_ui.dart';

import 'utils/utils.dart';

part 'berry_colors.dart';
part 'berry_text_theme.dart';
part 'theme_extensions.dart';

class BerryTheme {
  static ThemeData _getTheme({required BerryColors colors}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF673AB7),
      primary: const Color(0xFF673AB7),
      secondary: const Color(0xFF1E88E5),
      surface: Colors.white,
      error: const Color(0xFFF44336),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.bgBackground,
      fontFamily: 'Roboto',
      package: 'berry_template',
      textTheme: BerryTextStyles.theme(colors.textSecondary),
      appBarTheme: AppBarTheme(
        toolbarHeight: 85,
        leadingWidth: 244,
        backgroundColor: colors.bgFrameBG,
        shadowColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colors.bgFrameBG,
        surfaceTintColor: colors.bgFrameBG,
      ),
      dataTableTheme: DataTableThemeData(
        dividerThickness: 0.1,
        headingTextStyle: BerryTextStyles.bodySmMedium(),
        headingRowHeight: 42,
        headingRowAlignment: MainAxisAlignment.start,
        columnSpacing: 15,
      ),
      dividerColor: colors.border,
      cardTheme: CardThemeData(
        color: colors.bgCardBG,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: colors.border ?? Colors.transparent,
            width: 1,
          ),
        ),
        shadowColor: Color(0xFF000000).withValues(alpha: 0.3),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF673AB7),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 0,
        indent: 0,
        endIndent: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.bgTextboxBG,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colors.bgCardBG ?? Colors.transparent),
        ),
      ),
      extensions: [colors],
    );
  }

  static ThemeData get lightTheme {
    final colors = BerryColors.light();
    return _getTheme(colors: colors);
  }

  static ThemeData get dartTheme {
    final colors = BerryColors.dark();
    return _getTheme(colors: colors);
  }
}
