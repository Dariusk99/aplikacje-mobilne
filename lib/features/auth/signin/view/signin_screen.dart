import 'package:aplikacje_mobilne/features/auth/viewmodel/auth_view_model.dart';
import 'package:flutter/material.dart';

import 'package:aplikacje_mobilne/features/auth/signup/view/signup_screen.dart';

import '../../../home/view/home_screen.dart';
import '../widgets/email_user_text_field.dart';
import '../widgets/forget_password_prompt.dart';
import '../widgets/password_text_field.dart';
import '../widgets/sign_up_prompt.dart';
import '../widgets/sign_in_button.dart';
import '../widgets/sign_in_logo.dart';
import '../widgets/sign_in_title.dart';
import '../widgets/social_login_section.dart';

class SignInScreen extends StatefulWidget {
  const new({required this.authViewModel, super.key});

  final AuthViewModel authViewModel;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<void> _signIn() async {
    final user = await widget.authViewModel.signIn(
      _emailController.text,
      _passwordController.text,
    );

    if (!mounted) return;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid login or password'),
        ),
      );

      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const HomeScreen(),
      ),
    );
  }

  void _signUp() {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => SignUpScreen(authViewModel: widget.authViewModel)));
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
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

                      const SignInLogo(),

                      const SizedBox(height: 21),

                      const SignInTitle(),

                      const SizedBox(height: 46),

                      EmailUserTextField(controller: _emailController),

                      const SizedBox(height: 40),

                      PasswordTextField(controller: _passwordController),

                      const SizedBox(height: 40),

                      const ForgetPasswordPrompt(),

                      const SizedBox(height: 40),

                      SignInButton(onPressed: _signIn),

                      const SizedBox(height: 75),

                      const SocialLoginSection(),

                      const SizedBox(height: 103),

                      SignUpPrompt(onPressed: _signUp),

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
