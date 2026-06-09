import 'package:flutter/material.dart';
import 'package:wiredash/wiredash.dart';

import 'themes/theme_color.dart';

class WiredashApp extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;
  final String languageCode;

  const WiredashApp({
    super.key,
    required this.navigatorKey,
    required this.child,
    required this.languageCode,
  });

  @override
  Widget build(BuildContext context) {
    return Wiredash(
      projectId: 'dizi-ve-film-ts-3rjkxbc',
      secret: 'RS3KZBeIh6WF8oBmmLfpzCVjEFv6cTJl',
      options: WiredashOptionsData(
        locale: Locale.fromSubtags(languageCode: languageCode),
      ),
      theme: WiredashThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColor.royalBlue,
        secondaryColor: AppColor.violet,
        secondaryBackgroundColor: AppColor.vulcan,
      ),
      child: child,
    );
  }
}
