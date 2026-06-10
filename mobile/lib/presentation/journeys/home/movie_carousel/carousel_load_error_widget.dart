import 'package:flutter/material.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/constants/translation_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/common/extensions/string_extensions.dart';
import 'package:mobile/domain/entities/app_error.dart';
import 'package:mobile/presentation/widgets/button.dart';
import 'package:wiredash/wiredash.dart';

class CarouselLoadErrorWidget extends StatelessWidget {
  final AppErrorType errorType;
  final VoidCallback onPressed;

  const CarouselLoadErrorWidget({
    super.key,
    required this.errorType,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Sizes.p32.w.toDouble()),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            errorType == AppErrorType.api
                ? TranslationConstants.somethingWentWrong.t(context)
                : TranslationConstants.checkNetwork.t(context),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          OverflowBar(
            children: [
              Button(onPressed: onPressed, text: TranslationConstants.retry),
              Button(
                onPressed: () => Wiredash.of(context).show(),
                text: TranslationConstants.feedback,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
