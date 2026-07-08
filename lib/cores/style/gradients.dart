import 'package:flutter/material.dart';
import 'package:fooodak/cores/style/colors.dart';

class AppGradients {
  static LinearGradient dividerGradientLeft = LinearGradient(
    colors: [
      Colors.transparent,
      ColorsApp.textFieldColor.withOpacity(0.5),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static LinearGradient dividerGradientRight = LinearGradient(
    colors: [
      ColorsApp.textFieldColor.withOpacity(0.5),
      Colors.transparent,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
