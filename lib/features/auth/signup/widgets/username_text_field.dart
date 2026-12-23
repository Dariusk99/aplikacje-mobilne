import 'package:flutter/material.dart';

import '../../shared/widgets/auth_text_field.dart';

class UsernameTextField extends StatelessWidget {
  final TextEditingController controller;

  const UsernameTextField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return AuthTextField(
      controller: controller,
      hintText: 'Full Name',
      prefixIcon: Icons.person_outline,
      textShadow: true,
    );
  }
}
