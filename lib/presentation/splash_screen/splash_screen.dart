import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_calorie_analyzer/Core/utils/constants/images.dart';
import 'package:food_calorie_analyzer/widgets/loading_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
    _checkNavigationFlow();
  }

  Future<void> _checkNavigationFlow() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstLaunch = prefs.getBool('is_first_launch') ?? true;
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    final isGuest = prefs.getBool('is_guest') ?? false;

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      if (isGuest) {
        if (context.mounted) {
          context.go('/start_screen1');
        }
      } else if (isFirstLaunch) {
        await prefs.setBool('is_first_launch', false);
        if (context.mounted) {
          context.go('/start_screen1');
        }
      } else if (!isLoggedIn) {
        if (context.mounted) {
          context.go('/home');
        }
      } else {
        if (context.mounted) {
          context.go('/user_profile');
        }
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                Assets.imagesCal, // Replake sure to add your logo
                width: 200.w,
                height: 200.h,
              ),
              SizedBox(height: 20.h),
              const Text(
                'My Calorie',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 10.h),
              const LoadingWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
