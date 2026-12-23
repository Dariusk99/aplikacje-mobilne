import 'package:aplikacje_mobilne/features/auth/model/user.dart';
import 'package:aplikacje_mobilne/features/auth/signin/widgets/password_text_field.dart';
import 'package:aplikacje_mobilne/features/auth/signup/widgets/confirm_password_text_field.dart';
import 'package:aplikacje_mobilne/features/auth/signup/widgets/email_text_field.dart';
import 'package:aplikacje_mobilne/features/auth/signup/widgets/sign_in_prompt.dart';
import 'package:aplikacje_mobilne/features/auth/signup/widgets/sign_up_button.dart';
import 'package:aplikacje_mobilne/features/auth/signup/widgets/username_text_field.dart';
import 'package:aplikacje_mobilne/features/auth/viewmodel/auth_view_model.dart';
import 'package:flutter/material.dart';

import '../widgets/sign_up_back_button.dart';
import '../widgets/sign_up_title.dart';

class SignUpScreen extends StatefulWidget {
  final AuthViewModel authViewModel;

  const new({required this.authViewModel, super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _signIn() {
    Navigator.of(context).pop();
  }

  Future<void> _signUp() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.black,
        ),
      );
      return;
    }

    await widget.authViewModel.signUp(
      User(
        username: _usernameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );

    if (!mounted) return;

    _signIn();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Spacer(flex: 2),

                      SignUpBackButton(onPressed: _signIn),

                      const SizedBox(height: 101),

                      const SignUpTitle(),

                      const SizedBox(height: 46),

                      UsernameTextField(controller: _usernameController),

                      const SizedBox(height: 40),

                      EmailTextField(controller: _emailController),

                      const SizedBox(height: 40),

                      PasswordTextField(controller: _passwordController),

                      const SizedBox(height: 40),

                      ConfirmPasswordTextField(
                        controller: _confirmPasswordController,
                      ),

                      const SizedBox(height: 80),

                      SignUpButton(onPressed: _signUp),

                      const SizedBox(height: 140),

                      SignInPrompt(onPressed: _signIn),

                      const Spacer(flex: 2),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
