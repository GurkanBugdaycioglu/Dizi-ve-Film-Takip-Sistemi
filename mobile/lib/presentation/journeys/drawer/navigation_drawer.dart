import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/presentation/blocs/theme/theme_cubit.dart';
import 'package:mobile/presentation/themes/theme_color.dart';
import 'package:wiredash/wiredash.dart';

import '../../../common/constants/languages.dart';
import '../../../common/constants/route_constants.dart';
import '../../../common/constants/size_constants.dart';
import '../../../common/constants/translation_constants.dart';
import '../../../common/extensions/size_extensions.dart';
import '../../../common/extensions/string_extensions.dart';
import '../../blocs/language/language_cubit.dart';
import '../../blocs/login/login_cubit.dart';
import '../../widgets/app_dialog.dart';
import '../../widgets/logo.dart';
import 'navigation_expanded_list_item.dart';
import 'navigation_list_item.dart';

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: Sizes.p224.w,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.7),
              blurRadius: 4,
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: Sizes.p24.h,
                  bottom: Sizes.p18.h,
                  left: Sizes.p8.w,
                  right: Sizes.p8.w,
                ),
                child: Center(child: Logo(height: Sizes.p32.h)),
              ),
              NavigationListItem(
                title: TranslationConstants.favoriteMovies.t(context),
                onPressed: () {
                  Navigator.of(context).pushNamed(RouteList.favorite);
                },
              ),
              NavigationExpandedListItem(
                title: TranslationConstants.language.t(context),
                children: Languages.languages.map((e) => e.value).toList(),
                onPressed: (index) => _onLanguageSelected(index, context),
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
              BlocListener<LoginCubit, LoginState>(
                listenWhen: (previous, current) => current is LogoutSuccess,
                listener: (context, state) {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    RouteList.initial,
                    (route) => false,
                  );
                },
                child: NavigationListItem(
                  title: TranslationConstants.logout.t(context),
                  onPressed: () {
                    BlocProvider.of<LoginCubit>(context).logout();
                  },
                ),
              ),
              Spacer(),
              BlocBuilder<ThemeCubit, Themes>(
                builder: (context, theme) {
                  return Align(
                    alignment: Alignment.center,
                    child: IconButton(
                      onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                      icon: Icon(
                        theme == Themes.dark
                            ? Icons.brightness_4_sharp
                            : Icons.brightness_7_sharp,
                        color: context.read<ThemeCubit>().state == Themes.dark
                            ? Colors.white
                            : AppColor.vulcan,
                        size: Sizes.p20.w,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onLanguageSelected(int index, BuildContext context) {
    BlocProvider.of<LanguageCubit>(
      context,
    ).toggleLanguage(Languages.languages[index]);
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        title: TranslationConstants.about,
        description: TranslationConstants.aboutDescription,
        buttonText: TranslationConstants.okay,
        image: Image.asset('assets/pngs/tmdb_logo.png', height: Sizes.p32.h),
      ),
    );
  }
}
