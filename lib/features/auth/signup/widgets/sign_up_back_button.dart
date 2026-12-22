import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';

class SignUpBackButton extends StatelessWidget {
  const SignUpBackButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: AppColors.primaryColor,
        ),
        icon: const Icon(
          Icons.arrow_back_ios_new,
          size: 20,
        ),
        label: const Text(
          'Back',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1,
          ),
        ),
    );
  }
}