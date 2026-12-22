import 'package:flutter/cupertino.dart';

import '../../../../utils/app_colors.dart';

class ForgetPasswordPrompt extends StatelessWidget {
  const ForgetPasswordPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        'Forget Password?',
        style: TextStyle(
          fontFamily: 'Inter',
          color: AppColors.primaryColor,
          fontSize: 15,
          fontWeight: FontWeight.w700,
          height: 1,
          letterSpacing: 0,
        ),
      ),
    );
  }
}
