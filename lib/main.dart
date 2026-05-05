import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'constants/colors.dart';
import 'screens/welcome_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  // Must call this before Firebase.initializeApp()
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Audio Monitor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.cyberBlue,
        scaffoldBackgroundColor: AppColors.lightGray,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.cyberBlue,
          primary: AppColors.cyberBlue,
          secondary: AppColors.tealBlue,
        ),
        useMaterial3: true,
      ),
      // Check if user is already logged in
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // Still connecting to Firebase
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          // User is logged in → go to Dashboard
          if (snapshot.hasData) {
            return const DashboardScreen();
          }
          // User is not logged in → go to Welcome/Login
          return const WelcomeScreen();
        },
      ),
    );
  }
}