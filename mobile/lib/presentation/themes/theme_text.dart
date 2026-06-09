import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/presentation/themes/theme_color.dart';

class ThemeText {
  const ThemeText._();

  static TextTheme get _poppinsTextTheme => GoogleFonts.poppinsTextTheme();
  static TextStyle get whiteTitleLarge => /*HeadLine6*/
      (_poppinsTextTheme.titleLarge ?? const TextStyle()).copyWith(
        fontSize: Sizes.p20.sp.toDouble(),
        color: Colors.white,
      );

  static TextStyle get whiteHeadLineSmall => /*HeadLine5*/
      (_poppinsTextTheme.headlineSmall ?? const TextStyle()).copyWith(
        fontSize: Sizes.p24.sp.toDouble(),
        color: Colors.white,
      );

  static TextStyle get whiteTitleMedium => /*SubTitle1*/
      (_poppinsTextTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: Sizes.p16.sp.toDouble(),
        color: Colors.white,
      );

  static TextStyle get largeLabel => /*button*/
      (_poppinsTextTheme.labelLarge ?? const TextStyle()).copyWith(
        fontSize: Sizes.p24.sp.toDouble(),
        color: Colors.white,
      );

  static TextStyle get whiteBodyMedium => /*BodyText2*/
      (_poppinsTextTheme.bodyMedium ?? const TextStyle()).copyWith(
        color: Colors.white,
        fontSize: Sizes.p14.sp.toDouble(),
        wordSpacing: 0.25,
        letterSpacing: 0.25,
        height: 1.5,
      );
  static TextTheme getTextTheme() => TextTheme(
    headlineSmall: whiteHeadLineSmall,
    titleLarge: whiteTitleLarge,
    titleMedium: whiteTitleMedium,
    bodyMedium: whiteBodyMedium,
    labelLarge: largeLabel,
  );
}

extension ThemeTextExtension on TextTheme {
  TextStyle get royalBlueSubtitle1 => (titleMedium ?? const TextStyle())
      .copyWith(color: AppColor.royalBlue, fontWeight: FontWeight.w600);
}
