part of 'berry_theme.dart';

/// 4px-base spacing scale from the Berry UI Kit PDF Foundations.
abstract final class BerrySpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

/// Border radii scale from the Berry UI Kit PDF Foundations.
abstract final class BerryRadii {
  static const double sm = 4;
  static const double md = 8;
  static const double lg = 12;
  static const double pill = 999;
}

/// Responsive layout breakpoints aligned to Berry's 1440px 12-col desktop grid.
abstract final class BerryBreakpoints {
  static const double mobile = 600;
  static const double tablet = 1024;
  static const double desktop = 1440;
  static const double sidebarWidth = 260;
}
