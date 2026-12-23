import 'package:aplikacje_mobilne/features/auth/repository/user_repository.dart';
import 'package:aplikacje_mobilne/features/auth/service/auth_service.dart';
import 'package:aplikacje_mobilne/features/auth/viewmodel/auth_view_model.dart';
import 'package:aplikacje_mobilne/features/db/database.dart';
import 'package:flutter/material.dart';

import 'features/auth/signin/view/signin_screen.dart';

void main() {
  final appDatabase = AppDatabase();
  final userRepository = UserRepository(appDatabase);
  final authService = AuthService(userRepository);
  final authViewModel = AuthViewModel(authService);
  runApp(MyApp(authViewModel: authViewModel,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.authViewModel});

  final AuthViewModel authViewModel;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: SignInScreen(authViewModel: authViewModel),
    );
  }
}
