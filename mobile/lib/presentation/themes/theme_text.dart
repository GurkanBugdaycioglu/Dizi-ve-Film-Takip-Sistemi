import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';

class ThemeText {
  const ThemeText._();

  static TextTheme get _poppinsTextTheme => GoogleFonts.poppinsTextTheme();
  static TextStyle get _whiteHeadLine6 =>
      (_poppinsTextTheme.titleLarge ?? const TextStyle()).copyWith(
        fontSize: Sizes.p20.sp.toDouble(),
        color: Colors.white,
      );
  static TextTheme getTextTheme() => TextTheme(titleLarge: _whiteHeadLine6);
}
