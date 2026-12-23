import 'package:flutter/material.dart';

import '../../shared/widgets/auth_text_field.dart';

class EmailUserTextField extends StatelessWidget {
  final TextEditingController controller;

  const EmailUserTextField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return AuthTextField(
      controller: controller,
      hintText: 'Email or user name',
      prefixIcon: Icons.person_outline,
      textShadow: true,
    );
  }
}
