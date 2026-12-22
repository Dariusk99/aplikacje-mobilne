import 'package:flutter/material.dart';

import '../../signin/widgets/auth_text_field.dart';

class EmailTextField extends StatelessWidget {
  final TextEditingController controller;

  const EmailTextField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return AuthTextField(
      controller: controller,
      hintText: 'Email',
      prefixIcon: Icons.email_outlined,
      textShadow: true,
    );
  }
}
