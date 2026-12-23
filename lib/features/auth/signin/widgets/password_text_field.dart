import 'package:flutter/material.dart';

import '../../shared/widgets/auth_text_field.dart';

class PasswordTextField extends StatelessWidget {
  final TextEditingController controller;

  const PasswordTextField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return AuthTextField(
      controller: controller,
      hintText: 'Password',
      prefixIcon: Icons.lock_outline,
      obscureText: true,
      suffixIcon: const Icon(
        Icons.visibility_outlined,
        color: Color.fromRGBO(0, 0, 0, 0.70),
      ),
    );
  }
}
