import 'package:flutter/material.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/constants/translation_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/common/extensions/string_extensions.dart';
import 'package:mobile/presentation/themes/theme_color.dart';

import 'button.dart';

class AppDialog extends StatelessWidget {
  final String title, description, buttonText;
  final Widget image;

  const AppDialog({
    super.key,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColor.vulcan,
      elevation: Sizes.p32,
      insetPadding: EdgeInsets.all(Sizes.p32.w.toDouble()),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(Sizes.p8.w.toDouble())),
      ),
      child: Container(
        padding: EdgeInsets.only(
          top: Sizes.p4.h.toDouble(),
          left: Sizes.p16.w.toDouble(),
          right: Sizes.p16.w.toDouble(),
        ),
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: AppColor.vulcan, blurRadius: Sizes.p16)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title.t(context),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: Sizes.p6.h.toDouble()),
              child: Text(
                description.t(context),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            image,
            Button(
              onPressed: () {
                Navigator.of(context).pop();
              },
              text: TranslationConstants.okay,
            ),
          ],
        ),
      ),
    );
  }
}
