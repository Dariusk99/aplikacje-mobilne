import 'package:aplikacje_mobilne/features/auth/signin/widgets/social_login_button.dart';
import 'package:flutter/cupertino.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/app_images.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Or sign in with',
            style: TextStyle(
              fontFamily: 'Inter',
              color: AppColors.primaryColor,
              fontSize: 15,
              fontWeight: FontWeight.w400,
              height: 1,
              letterSpacing: 0,
              shadows: [
                Shadow(
                  color: Color.fromRGBO(0, 0, 0, 0.25),
                  offset: Offset(0, 3),
                  blurRadius: 6,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SocialLoginButton(assetPath: AppImages.google, onPressed: () {}),

              const SizedBox(width: 24),

              SocialLoginButton(
                assetPath: AppImages.facebook,
                onPressed: () {},
              ),

              const SizedBox(width: 24),

              SocialLoginButton(assetPath: AppImages.x, onPressed: () {}),

              const SizedBox(width: 24),

              SocialLoginButton(
                assetPath: AppImages.linkedin,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
