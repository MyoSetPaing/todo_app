import 'package:flutter/widgets.dart';

import 'breakpoints.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (Breakpoints.isDesktop(width)) {
      return desktop ?? tablet ?? mobile;
    }
    if (Breakpoints.isTablet(width)) {
      return tablet ?? mobile;
    }
    return mobile;
  }
}
