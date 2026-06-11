import 'package:flutter/material.dart';

import '../../../common/constants/size_constants.dart';
import '../../../common/extensions/size_extensions.dart';
import '../../widgets/logo.dart';
import 'login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: Sizes.p32.h),
              child: Logo(key: const ValueKey('logo_key'), height: Sizes.p40.h),
            ),
            Expanded(child: LoginForm(key: const ValueKey('login_form_key'))),
          ],
        ),
      ),
    );
  }
}
