import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/profile_menu/setting.dart';

class ViewProfile extends StatelessWidget {
  const ViewProfile({super.key});

  @override
  Widget build(BuildContext context) {
    const Color themeGreen = Color(0xff35CA60);
    const Color darkGreen = Color(0xFF0B6A4D);

    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                /// Gradient background
                Container(
                  height: 200.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [themeGreen, darkGreen],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(40.r),
                    ),
                  ),
                ),

                /// Back and Settings buttons
                Positioned(
                  top: 40.h,
                  left: 20.w,
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28.sp,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Positioned(
                  top: 40.h,
                  right: 20.w,
                  child: IconButton(
                    icon: Icon(
                      Icons.settings,
                      color: Colors.white,
                      size: 28.sp,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                ),

                /// Profile Image
                Positioned(
                  bottom: -50.h,
                  left: MediaQuery.of(context).size.width / 2 - 50.w,
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundImage: AssetImage('assets/images/Ellipse.png'),
                    backgroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 60.h),

            /// Name
            Text(
              'Haley Jessica',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1D3D),
              ),
            ),
            SizedBox(height: 5.h),

            /// Role
            Text(
              'UX Designer | AI Enthusiast',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 20.h),

            /// Stats Card
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                elevation: 5,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('Projects', '24', themeGreen),
                      _buildStatItem('Followers', '1.2k', themeGreen),
                      _buildStatItem('Rating', '4.8', themeGreen),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            /// About Me Card
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                elevation: 5,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'About Me',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1D3D),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Passionate UX Designer with experience building scalable and responsive mobile applications. Loves AI, design, and clean code.',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            /// Skills Card
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                elevation: 5,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Skills',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1D3D),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Wrap(
                        spacing: 10.w,
                        runSpacing: 10.h,
                        children: [
                          _buildSkillChip('Flutter', themeGreen),
                          _buildSkillChip('Dart', themeGreen),
                          _buildSkillChip('Firebase', themeGreen),
                          _buildSkillChip('AI', themeGreen),
                          _buildSkillChip('UI/UX Design', themeGreen),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, String value, Color themeColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: themeColor,
          ),
        ),
        SizedBox(height: 5.h),
        Text(title, style: TextStyle(color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildSkillChip(String skill, Color themeColor) {
    return Chip(
      label: Text(skill),
      backgroundColor: themeColor.withOpacity(0.2),
      labelStyle: TextStyle(color: themeColor, fontWeight: FontWeight.w600),
    );
  }
}
