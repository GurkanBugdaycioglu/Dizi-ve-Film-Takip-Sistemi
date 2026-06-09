import 'package:flutter/material.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/presentation/themes/theme_color.dart';

class Separator extends StatelessWidget {
  const Separator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Sizes.p1.h.toDouble(),
      width: Sizes.p80.w.toDouble(),
      padding: EdgeInsets.only(
        top: Sizes.p2.h.toDouble(),
        bottom: Sizes.p6.h.toDouble(),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(Sizes.p1.h.toDouble())),
        gradient: LinearGradient(colors: [AppColor.violet, AppColor.royalBlue]),
      ),
    );
  }
}
