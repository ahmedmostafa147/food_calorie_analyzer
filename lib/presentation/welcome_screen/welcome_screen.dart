import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_calorie_analyzer/Core/utils/constants/images.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildWelcomeContent(context),
    );
  }

  Widget _buildWelcomeContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Background image
          Image.asset(
            Assets.imagesImgImg,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 516.h,
          ),
          // Buttons section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Login button
                MaterialButton(
                    onPressed: () {},
                    child: Text('Login'),
                    color: Colors.black,
                    textColor: Colors.white,
                    minWidth: double.infinity,
                    height: 50.h,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    )),
                SizedBox(height: 20.h),
                // Register button
                MaterialButton(
                    onPressed: () {},
                    child: Text('Register'),
                    color: Colors.white,
                    textColor: Colors.black,
                    minWidth: double.infinity,
                    height: 50.h,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      side: BorderSide(color: Colors.grey),
                    )),
                SizedBox(height: 40.h),
                // Continue as guest text
                GestureDetector(
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('is_guest', true);
                    if (context.mounted) {
                      context.go('/age');
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 30.h),
                    child: Text(
                      'Continue as a guest',
                      style: TextStyle(
                        fontSize: 20.sp,
                        color: Color(0xFF35C2C1),
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF35C2C1),
                        decorationThickness: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
