import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/course_details_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/certificate_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const LearnHubApp());
}

class LearnHubApp extends StatelessWidget {
  const LearnHubApp({super.key});

  static const Color navyDark = Color(0xFF140E3A);
  static const Color yellowAccent = Color(0xFFF6C828);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color softGray = Color(0xFFF4F5F9);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LearnHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: navyDark,
        scaffoldBackgroundColor: surfaceWhite,
        colorScheme: ColorScheme.fromSeed(
          seedColor: navyDark,
          primary: navyDark,
          secondary: yellowAccent,
          surface: surfaceWhite,
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/course-details': (context) => const CourseDetailsScreen(),
        '/quiz': (context) => const QuizScreen(),
        '/certificate': (context) => const CertificateScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

