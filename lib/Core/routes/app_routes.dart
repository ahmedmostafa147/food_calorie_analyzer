import 'package:flutter/material.dart';
import 'package:food_calorie_analyzer/presentation/home/home.dart';
import 'package:food_calorie_analyzer/presentation/scanning/scanning_screen.dart';
import '../../presentation/welcome_screen/welcome_screen.dart';
import '../../presentation/start_screen1/start_screen1.dart';
import '../../presentation/weight/weight.dart';
import '../../presentation/age/age.dart';
import '../../presentation/user_profile/user_profile.dart';
import '../../presentation/nutrition_reuslts/nutrition_result.dart';
import '../../presentation/splash_screen/splash_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const String splashScreen = '/splash_screen';

  static const String startScreen1 = '/start_screen1';
  static const String weight = '/weight';
  static const String age = '/age';
  static const String welcomeScreen = '/welcome_screen';
  static const String home = '/home';
  static const String userProfile = '/user_profile';
  static const String nutritionResults = '/nutrition_results';
  static const String initialRoute = '/splash_screen';

  static const String scanning = '/scanning';

  static final GoRouter router = GoRouter(
    initialLocation: initialRoute,
    routes: [
      GoRoute(
        path: welcomeScreen,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: startScreen1,
        builder: (context, state) => const StartScreen1(),
      ),
      GoRoute(
        path: weight,
        builder: (context, state) => const Weight(),
      ),
      GoRoute(
        path: age,
        builder: (context, state) => const AgeSelectionScreen(),
      ),
      GoRoute(
        path: userProfile,
        builder: (context, state) => const UserProfile(),
      ),
      GoRoute(
        path: '/nutrition_results',
        builder: (context, state) => NutritionResults(
          resultData: state.extra as Map<String, dynamic>,
        ),
      ),
      GoRoute(
        path: splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const Home(),
      ),
      GoRoute(
        path: scanning,
        builder: (context, state) => ScanningScreen(
          imagePath: state.extra as String,
        ),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Text('Error: ${state.error}'),
        ),
      );
    },
  );
}
