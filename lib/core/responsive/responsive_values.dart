import 'package:flutter/widgets.dart';

import 'breakpoints.dart';

abstract final class ResponsiveValues {
  static double pagePadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (Breakpoints.isDesktop(width)) {
      return 32;
    }
    if (Breakpoints.isTablet(width)) {
      return 24;
    }
    return 16;
  }

  static double contentMaxWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (Breakpoints.isDesktop(width)) {
      return 960;
    }
    if (Breakpoints.isTablet(width)) {
      return 720;
    }
    return double.infinity;
  }

  static int gridCrossAxisCount(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (Breakpoints.isDesktop(width)) {
      return 3;
    }
    if (Breakpoints.isTablet(width)) {
      return 2;
    }
    return 1;
  }
}
