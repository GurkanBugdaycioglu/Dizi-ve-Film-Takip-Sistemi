import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/common/screenutil/screenutil.dart';
import 'package:mobile/presentation/widgets/logo.dart';

class MovieAppBar extends StatelessWidget {
  const MovieAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: ScreenUtil().statusBarHeight + Sizes.p16.h,
        left: Sizes.p12.w.toDouble(),
        right: Sizes.p12.w.toDouble(),
      ),
      child: Row(
        children: <Widget>[
          IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: SvgPicture.asset(
              'assets/svgs/menu.svg',
              height: Sizes.p24.h.toDouble(),
            ),
          ),
          Expanded(child: Logo(height: Sizes.p28)),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.search,
              color: Colors.white,
              size: Sizes.p24.h.toDouble(),
            ),
          ),
        ],
      ),
    );
  }
}
