import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({Key? key}) : super(key: key);

  Widget _buildProfileMenuItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? Colors.black87, size: 22.h),
            SizedBox(width: 15.h),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.h,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'My Profile',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: Colors.black),
            onPressed: () {
              // Open settings
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Profile header
          Container(
            padding: EdgeInsets.symmetric(vertical: 24.h),
            child: Column(
              children: [
                // Profile image
                Container(
                  height: 80.h,
                  width: 80.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[200],
                  ),
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: 24.h,
                        width: 24.h,
                        decoration: BoxDecoration(
                          color: Color(0xFF34C2C1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 14.h,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Mohammed',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '@lit_mohammed',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          // Menu items
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: Column(
                children: [
                  _buildProfileMenuItem(
                    title: 'Daily Intake',
                    icon: Icons.calendar_today_outlined,
                    onTap: () {},
                  ),
                  _buildProfileMenuItem(
                    title: 'My Meals',
                    icon: Icons.restaurant_menu_outlined,
                    onTap: () {},
                  ),
                  _buildProfileMenuItem(
                    title: 'Nutrition Report',
                    icon: Icons.assessment_outlined,
                    onTap: () {},
                  ),
                  _buildProfileMenuItem(
                    title: 'Favorites Food',
                    icon: Icons.favorite_border,
                    onTap: () {},
                  ),
                  _buildProfileMenuItem(
                    title: 'Log out',
                    icon: Icons.logout,
                    iconColor: Colors.red[400],
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),

          // Bottom navigation bar
          // Container(
          //   height: 70.h,
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withOpacity(0.05),
          //         blurRadius: 10,
          //         offset: Offset(0, -5),
          //       ),
          //     ],
          //   ),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
          //     children: [
          //       IconButton(
          //         icon: Icon(Icons.home_outlined),
          //         onPressed: () {
          //           // Navigate to home screen
          //         },
          //       ),
          //       IconButton(
          //         icon: Icon(Icons.fastfood_outlined),
          //         onPressed: () {
          //           // Navigate to food screen
          //         },
          //       ),
          //       // FAB in the middle
          //       Container(
          //         height: 50.h,
          //         width: 50.h,
          //         decoration: BoxDecoration(
          //           color: Color(0xFF34C2C1),
          //           shape: BoxShape.circle,
          //         ),
          //         child: Icon(
          //           Icons.add,
          //           color: Colors.white,
          //         ),
          //       ),
          //       IconButton(
          //         icon: Icon(Icons.bar_chart_outlined),
          //         onPressed: () {
          //           // Navigate to stats screen
          //         },
          //       ),
          //       IconButton(
          //         icon: Icon(Icons.person_outline, color: Color(0xFF34C2C1)),
          //         onPressed: () {
          //           // Already on profile screen
          //         },
          //       ),
          //     ],
          //   ),
        ],
      ),
    );
  }
}
