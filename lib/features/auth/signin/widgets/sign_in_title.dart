import 'package:flutter/cupertino.dart';

import '../../../../utils/app_colors.dart';

class SignInTitle extends StatelessWidget {
  const SignInTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Sign in',
      style: TextStyle(
        fontFamily: 'Inter',
        color: AppColors.primaryColor,
        fontSize: 30,
        fontWeight: FontWeight.w700,
        height: 1,
        letterSpacing: 0,
      ),
    );
  }
}
