part of 'berry_theme.dart';

/// Raw color palette extracted from the Berry - Free Dashboard UI Kit PDFs.
abstract final class BerryPalette {
  // Primary (Blue)
  static const Color blue50 = Color(0xFFE3F2FD);
  static const Color blue200 = Color(0xFF90CAF9);
  static const Color blue500 = Color(0xFF2196F3);
  static const Color blue600 = Color(0xFF1E88E5);
  static const Color blue800 = Color(0xFF1565C0);

  // Secondary (DeepPurple)
  static const Color deepPurple50 = Color(0xFFEDE7F6);
  static const Color deepPurple200 = Color(0xFFB39DDB);
  static const Color deepPurple500 = Color(0xFF673AB7);
  static const Color deepPurple600 = Color(0xFF5E35B1);
  static const Color deepPurple800 = Color(0xFF4527A0);
  static const Color deepPurpleAccent = Color(0xFF651FFF);

  // Success (Green)
  static const Color greenA100 = Color(0xFFB9F6CA);
  static const Color greenA200 = Color(0xFF69F0AE);
  static const Color greenA700 = Color(0xFF00C853);

  // Danger (DeepOrange / Red)
  static const Color deepOrange50 = Color(0xFFFBE9E7);
  static const Color deepOrange200 = Color(0xFFFFAB91);
  static const Color deepOrange800 = Color(0xFFD84315);
  static const Color red800 = Color(0xFFC62828);

  // Warning (Amber) — Amber-50 is #FFF8E1 per PDF vector fills
  static const Color amber50 = Color(0xFFFFF8E1);
  static const Color amberA100 = Color(0xFFFFE57F);
  static const Color amber500 = Color(0xFFFFC107);

  // Neutrals & Light Slate
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey800 = Color(0xFF212121);

  static const Color slate50 = Color(0xFFF8FAFC);
  static const Color slate100 = Color(0xFFEEF2F6);
  static const Color slate200 = Color(0xFFE3E8EF);
  static const Color slate500 = Color(0xFF697586);
  static const Color slate600 = Color(0xFF4B5565);
  static const Color slate700 = Color(0xFF364152);
  static const Color slate900 = Color(0xFF121926);

  // Dark Mode Navy Surface Ladder
  static const Color darkShell = Color(0xFF111936);
  static const Color darkCanvas = Color(0xFF1A223F);
  static const Color darkCard = Color(0xFF212946);
  static const Color darkElevated = Color(0xFF29314F);
  static const Color darkTextTitle = Color(0xFFD7DCEC);
  static const Color darkTextBody = Color(0xFFBDC8F0);
  static const Color darkBorder = Color(0x33BDC8F0);

  // Dark semantic soft backgrounds (15% alpha)
  static const Color darkSuccessBg = Color(0x2600C853);
  static const Color darkWarningBg = Color(0x26FFC107);
  static const Color darkErrorBg = Color(0x26D84315);
  static const Color darkInfoBg = Color(0x262196F3);
}
