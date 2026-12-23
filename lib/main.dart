import 'package:aplikacje_mobilne/features/auth/repository/user_repository.dart';
import 'package:aplikacje_mobilne/features/auth/service/auth_service.dart';
import 'package:aplikacje_mobilne/features/auth/service/session_service.dart';
import 'package:aplikacje_mobilne/features/auth/viewmodel/auth_view_model.dart';
import 'package:aplikacje_mobilne/features/db/database.dart';
import 'package:flutter/material.dart';

import 'features/auth/signin/view/signin_screen.dart';
import 'features/home/view/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appDatabase = AppDatabase();
  final userRepository = UserRepository(appDatabase);
  final authService = AuthService(userRepository);
  final sessionService = SessionService();
  final authViewModel = AuthViewModel(authService, sessionService);

  final isLoggedIn = await sessionService.isLoggedIn();
  runApp(MyApp(authViewModel: authViewModel, isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.authViewModel, required this.isLoggedIn});

  final AuthViewModel authViewModel;
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: isLoggedIn
          ? const HomeScreen()
          : SignInScreen(authViewModel: authViewModel),    );
  }
}
