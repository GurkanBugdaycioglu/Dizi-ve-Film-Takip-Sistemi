import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../common/constants/size_constants.dart';
import '../../common/extensions/size_extensions.dart';
import 'theme_color.dart';

class ThemeText {
  const ThemeText._();

  static TextTheme get _poppinsTextTheme => GoogleFonts.poppinsTextTheme();

  static TextStyle? get titleLarge => _poppinsTextTheme.titleLarge?.copyWith(
    fontSize: Sizes.p16.sp.clamp(12, 24),
    color: Colors.white,
  );

  static TextStyle? get headlineSmall => _poppinsTextTheme.headlineSmall
      ?.copyWith(fontSize: Sizes.p24.sp, color: Colors.white);

  static TextStyle? get titleMedium => _poppinsTextTheme.titleMedium?.copyWith(
    fontSize: Sizes.p14.sp.clamp(10, 20),
    color: Colors.white,
  );

  static TextStyle? get labelLarge => _poppinsTextTheme.labelLarge?.copyWith(
    fontSize: Sizes.p12.sp.clamp(8, 16),
    color: Colors.white,
  );

  static TextStyle? get bodyMedium => _poppinsTextTheme.bodyMedium?.copyWith(
    color: Colors.white,
    fontSize: Sizes.p12.sp.clamp(8, 16),
    wordSpacing: 0.25,
    letterSpacing: 0.25,
    height: 1.5,
  );

  static TextStyle? get bodySmall => _poppinsTextTheme.bodySmall?.copyWith(
    color: AppColor.vulcan,
    fontSize: Sizes.p14.sp.clamp(10, 20),
    wordSpacing: 0.25,
    letterSpacing: 0.25,
    height: 1.5,
  );

  static TextStyle? get _vulcantitleLarge =>
      titleLarge?.copyWith(color: AppColor.vulcan);

  static TextStyle? get _vulcanheadlineSmall =>
      headlineSmall?.copyWith(color: AppColor.vulcan);

  static TextStyle? get vulcantitleMedium =>
      titleMedium?.copyWith(color: AppColor.vulcan);

  static TextStyle? get vulcanbodyMedium =>
      bodyMedium?.copyWith(color: AppColor.vulcan);

  static TextStyle? get _lightbodySmall =>
      bodySmall?.copyWith(color: Colors.white);

  static TextStyle? get _vulcanlabelLarge =>
      labelLarge?.copyWith(color: AppColor.vulcan);

  static TextTheme getTextTheme() => TextTheme(
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    bodyMedium: bodyMedium,
    labelLarge: labelLarge,
    bodySmall: bodySmall,
  );

  static TextTheme getLightTextTheme() => TextTheme(
    headlineSmall: _vulcanheadlineSmall,
    titleLarge: _vulcantitleLarge,
    titleMedium: vulcantitleMedium,
    bodyMedium: vulcanbodyMedium,
    labelLarge: _vulcanlabelLarge,
    bodySmall: _lightbodySmall,
  );
}

extension ThemeTextExtension on TextTheme {
  TextStyle? get royalBluetitleMedium => titleMedium?.copyWith(
    color: AppColor.royalBlue,
    fontWeight: FontWeight.w600,
  );

  TextStyle? get greytitleMedium => titleMedium?.copyWith(color: Colors.grey);

  TextStyle? get violettitleLarge =>
      titleLarge?.copyWith(color: AppColor.violet);

  TextStyle? get vulcanbodyMedium =>
      bodyMedium?.copyWith(color: AppColor.vulcan, fontWeight: FontWeight.w600);

  TextStyle? get whitebodyMedium =>
      vulcanbodyMedium?.copyWith(color: Colors.white);

  TextStyle? get greybodySmall => bodySmall?.copyWith(color: Colors.grey);

  TextStyle? get orangetitleMedium =>
      titleMedium?.copyWith(color: Colors.orangeAccent);
}
