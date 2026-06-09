import 'package:flutter/material.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/extensions/string_extensions.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/presentation/themes/theme_color.dart';

class Button extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const Button({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColor.royalBlue, AppColor.violet]),
        borderRadius: BorderRadius.all(Radius.circular(Sizes.p20.w.toDouble())),
      ),
      padding: EdgeInsets.symmetric(horizontal: Sizes.p16.w.toDouble()),
      margin: EdgeInsets.symmetric(vertical: Sizes.p10.h.toDouble()),
      height: Sizes.p16.h.toDouble(),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text.t(context),
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
