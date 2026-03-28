import 'package:flutter/material.dart';

import 'responsive_builder.dart';
import 'screen_size.dart';

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
  });

  final Widget mobile;
  final Widget tablet;

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (_, ScreenSizeInfo screenSizeInfo) {
        return screenSizeInfo.isTablet ? tablet : mobile;
      },
    );
  }
}
