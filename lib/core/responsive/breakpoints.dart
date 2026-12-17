import 'package:flutter/widgets.dart';

enum ScreenType { mobile, tablet }

/// ขนาดหน้าจอ: mobile < 600, tablet >= 600
abstract final class Breakpoints {
  static const double tablet = 600;

  static ScreenType of(double width) =>
      width >= tablet ? ScreenType.tablet : ScreenType.mobile;

  static ScreenType screenTypeOf(BuildContext context) =>
      of(MediaQuery.sizeOf(context).width);

  static bool isMobile(BuildContext context) =>
      screenTypeOf(context) == ScreenType.mobile;

  static bool isTablet(BuildContext context) =>
      screenTypeOf(context) == ScreenType.tablet;
}
