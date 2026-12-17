import 'package:flutter/material.dart';
import 'package:footy_hub/providers/quiz_provider.dart';
import 'package:provider/provider.dart';

import 'consts/app_routes.dart';
import 'consts/app_theme.dart';
import 'providers/auth_provider.dart';
import 'services/auth_service.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/quiz/quiz_screen.dart';
import 'models/quiz_result.dart';
import 'screens/result/result_screen.dart';
import 'services/quiz_service.dart';
import 'providers/leaderboard_provider.dart';
import 'screens/leaderboard/leaderboard_screen.dart';
import 'screens/main/main_shell.dart';
import 'screens/admin/admin_screen.dart'; 
import 'screens/admin/admin_quiz_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<QuizService>(create: (_) => MockQuizService()),
        ChangeNotifierProvider(create: (_) => AuthProvider(MockAuthService())),
        ChangeNotifierProvider(
          create: (context) => QuizProvider(context.read<QuizService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => LeaderboardProvider(context.read<QuizService>()),
        ),
      ],
      child: MaterialApp(
        title: 'FootyHub',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppRoutes.splash:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case AppRoutes.auth:
              return MaterialPageRoute(builder: (_) => const AuthScreen());
            case AppRoutes.forgotPassword:
              return MaterialPageRoute(
                builder: (_) => const ForgotPasswordScreen(),
              );
            case AppRoutes.home:
              return MaterialPageRoute(builder: (_) => const MainShell());
            case AppRoutes.quiz:
              return MaterialPageRoute(builder: (_) => const QuizScreen());
            case AppRoutes.result:
              final result = settings.arguments as QuizResult;
              return MaterialPageRoute(
                builder: (_) => ResultScreen(result: result),
              );
            case AppRoutes.leaderboard:
              return MaterialPageRoute(builder: (_) => const LeaderboardScreen());
            case AppRoutes.admin:
              return MaterialPageRoute(
                builder: (context) => context.read<AuthProvider>().isAdmin
                    ? const AdminScreen()
                    : const MainShell(),
              );
            case AppRoutes.adminQuizForm:
              return MaterialPageRoute(builder: (_) => const AdminQuizFormScreen());
            default:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
          }
        },
      ),
    );
  }
}
