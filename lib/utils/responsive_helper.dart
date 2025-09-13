import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  static double getScreenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double getScreenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static EdgeInsets getScreenPadding(BuildContext context) {
    final width = getScreenWidth(context);
    if (width < 600) {
      return const EdgeInsets.symmetric(horizontal: 20);
    } else if (width < 1024) {
      return const EdgeInsets.symmetric(horizontal: 40);
    } else {
      return EdgeInsets.symmetric(horizontal: width * 0.1);
    }
  }

  static double getFontSize(BuildContext context, double baseFontSize) {
    final width = getScreenWidth(context);
    if (width < 600) {
      return baseFontSize;
    } else if (width < 1024) {
      return baseFontSize * 1.1;
    } else {
      return baseFontSize * 1.2;
    }
  }

  static int getGridCrossAxisCount(BuildContext context) {
    final width = getScreenWidth(context);
    if (width < 600) {
      return 3;
    } else if (width < 1024) {
      return 4;
    } else {
      return 6;
    }
  }
}
