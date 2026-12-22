import 'package:flutter/material.dart';

import 'package:aplikacje_mobilne/utils/app_images.dart';

class SignInLogo extends StatelessWidget {
  const SignInLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppImages.logo,
        width: 129,
        height: 129,
        fit: BoxFit.contain,
      ),
    );
  }
}
