import 'package:flutter/material.dart';

import '../../common/constants/size_constants.dart';
import '../../common/extensions/size_extensions.dart';
import '../themes/theme_color.dart';

class Separator extends StatelessWidget {
  const Separator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Sizes.p1.h,
      width: Sizes.p80.w,
      padding: EdgeInsets.only(top: Sizes.p2.h, bottom: Sizes.p6.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(Sizes.p1.h)),
        gradient: LinearGradient(colors: [AppColor.violet, AppColor.royalBlue]),
      ),
    );
  }
}
