import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';

class SignInPrompt extends StatelessWidget {
  final VoidCallback onPressed;

  const SignInPrompt({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Already have account? ",
            style: TextStyle(
              fontFamily: 'Inter',
              color: AppColors.primaryColor,
              fontSize: 14,
            ),
          ),
          TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              'Sign In',
              style: TextStyle(
                fontFamily: 'Inter',
                color: AppColors.primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
