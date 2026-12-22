import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';

class SignUpTitle extends StatelessWidget {
  const SignUpTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Sign Up',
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