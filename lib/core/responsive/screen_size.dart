enum ScreenSize {
  mobile,
  tablet,
}

class ScreenSizeInfo {
  const ScreenSizeInfo({
    required this.width,
    required this.height,
    required this.screenSize,
  });

  static const double tabletBreakpoint = 700;

  final double width;
  final double height;
  final ScreenSize screenSize;

  bool get isMobile => screenSize == ScreenSize.mobile;

  bool get isTablet => screenSize == ScreenSize.tablet;

  static ScreenSizeInfo fromDimensions({
    required double width,
    required double height,
  }) {
    return ScreenSizeInfo(
      width: width,
      height: height,
      screenSize:
          width >= tabletBreakpoint ? ScreenSize.tablet : ScreenSize.mobile,
    );
  }
}
