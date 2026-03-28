import 'package:flutter/material.dart';

import 'screen_size.dart';

typedef ResponsiveWidgetBuilder = Widget Function(
  BuildContext context,
  ScreenSizeInfo screenSizeInfo,
);

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  final ResponsiveWidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Size mediaSize = MediaQuery.sizeOf(context);
        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : mediaSize.width;
        final double height = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : mediaSize.height;

        final ScreenSizeInfo screenSizeInfo = ScreenSizeInfo.fromDimensions(
          width: width,
          height: height,
        );

        return builder(context, screenSizeInfo);
      },
    );
  }
}
