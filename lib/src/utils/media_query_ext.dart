import 'package:flutter/widgets.dart';

import '../berry_theme.dart';

extension BerryBreakpointExt on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isMobile => screenWidth < BerryBreakpoints.mobile;

  bool get isTablet =>
      screenWidth >= BerryBreakpoints.mobile &&
      screenWidth < BerryBreakpoints.tablet;

  bool get isDesktop => screenWidth >= BerryBreakpoints.tablet;
}
