import 'package:flutter/material.dart';

import '../core/theme/app_colours.dart';


extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => Theme.of(this).colorScheme;

  TextTheme get text => Theme.of(this).textTheme;

  /// Extra colours from the design kit (unread bar, skeleton, read card...).
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;

  Size get screenSize => MediaQuery.sizeOf(this);

  double get screenWidth => screenSize.width;

  double get screenHeight => screenSize.height;

  bool get isTablet => screenWidth >= 600;

  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }
}
