import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/common/constants/languages.dart';
import 'package:mobile/common/constants/size_constants.dart';
import 'package:mobile/common/constants/translation_constants.dart';
import 'package:mobile/common/extensions/size_extensions.dart';
import 'package:mobile/common/extensions/string_extensions.dart';
import 'package:mobile/presentation/blocs/language/language_bloc.dart';
import 'package:mobile/presentation/journeys/drawer/navigation_expanded_list_item.dart';
import 'package:mobile/presentation/journeys/drawer/navigation_list_item.dart';
import 'package:mobile/presentation/widgets/app_dialog.dart';
import 'package:mobile/presentation/widgets/logo.dart';
import 'package:wiredash/wiredash.dart';

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.7),
            blurRadius: 4,
          ),
        ],
      ),
      width: Sizes.p300.w.toDouble(),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: Sizes.p8.h.toDouble(),
                bottom: Sizes.p18.h.toDouble(),
                left: Sizes.p8.w.toDouble(),
                right: Sizes.p8.w.toDouble(),
              ),
              child: Logo(height: Sizes.p20.h.toDouble()),
            ),
            NavigationListItem(
              title: TranslationConstants.favoriteMovies.t(context),
              onPressed: () {},
            ),
            NavigationExpandedListItem(
              title: TranslationConstants.language.t(context),
              children: Languages.languages.map((e) => e.value).toList(),
              onPressed: (index) {
                BlocProvider.of<LanguageBloc>(
                  context,
                ).add(ToggleLanguageEvent(Languages.languages[index]));
              },
            ),
            NavigationListItem(
              title: TranslationConstants.feedback.t(context),
              onPressed: () {
                Navigator.of(context).pop();
                Wiredash.of(context).show();
              },
            ),
            NavigationListItem(
              title: TranslationConstants.about.t(context),
              onPressed: () {
                Navigator.of(context).pop();
                _showDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        title: TranslationConstants.about,
        description: TranslationConstants.aboutDescription,
        buttonText: TranslationConstants.okay,
        image: Image.asset(
          'assets/pngs/tmdb_logo.png',
          height: Sizes.p32.h.toDouble(),
        ),
      ),
    );
  }
}
