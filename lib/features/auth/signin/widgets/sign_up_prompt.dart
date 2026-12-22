import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';

class SignUpPrompt extends StatelessWidget {
  final VoidCallback onPressed;

  const SignUpPrompt({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Don't have account? ",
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
              'Sign up',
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
