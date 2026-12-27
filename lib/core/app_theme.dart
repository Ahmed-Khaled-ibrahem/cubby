import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

ThemeData buildAppTheme(Brightness brightness) {
  final colors = ColorScheme.fromSeed(
    seedColor: Colors.indigo,
    brightness: brightness,
  );
  // The app bar would choose this from its own color, which is transparent and
  // counts as dark.
  final statusBar = brightness == Brightness.light
      ? SystemUiOverlayStyle.dark
      : SystemUiOverlayStyle.light;
  return ThemeData(
    colorScheme: colors,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      centerTitle: true,
      systemOverlayStyle: statusBar.copyWith(
        statusBarColor: Colors.transparent,
      ),
    ),
  );
}
