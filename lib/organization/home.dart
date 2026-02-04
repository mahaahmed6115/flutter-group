import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/organization/Jops.dart';
import 'package:hireup/organization/candaite.dart';
import 'package:hireup/organization/companymenu.dart';
import 'package:hireup/organization/post.dart';
import 'package:hireup/organization/setting.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final Color navyColor = const Color(0xFF005461);
  final Color darkGreen = const Color(0xFF0C7779);
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // القائمة اللي بتحدد هنعرض إيه بناءً على الاختيار تحت
    final List<Widget> screens = [
      _buildHomeContent(), // Index 0
      const ManageJobsScreen(), // Index 1
      const CandidatesScreen(), // Index 2 ✅
      const Notificationspage(),
      const Center(child: Text("Settings")), // Index 3
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),
      body: screens[_currentIndex], // ✅ هنا بيتم التبديل تلقائياً
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  // محتوى الهوم (تم فصله عشان الكود ميكبرش بزيادة)
  Widget _buildHomeContent() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.fromLTRB(24.w, 60.h, 24.w, 35.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [navyColor, const Color(0xFF2A2E5D)],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello, Recruitment Team! 👋',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'HireUP Business',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => CompanyMenu.show(context),
                      child: Container(
                        padding: EdgeInsets.all(2.r),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: darkGreen, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage(
                            'assets/images/Ellipse.png',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 35.h),
                Row(
                  children: [
                    _buildQuickStat(
                      '12',
                      'Active Jobs',
                      Icons.work_history_rounded,
                    ),
                    SizedBox(width: 15.w),
                    _buildQuickStat('85', 'Applicants', Icons.groups_rounded),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader('Quick Actions', hasSeeAll: false),
                SizedBox(height: 16.h),
                _buildPostJobBanner(context),
                SizedBox(height: 32.h),
                _buildSectionHeader('Recent Applicants'),
                SizedBox(height: 16.h),
                _buildApplicantItem(
                  'Maha Ahmed',
                  'Flutter Developer',
                  '10m ago',
                ),
                _buildApplicantItem('Noha Ahmed', 'UI/UX Designer', '2h ago'),
                _buildApplicantItem(
                  'Amera Mostafa',
                  'Product Manager',
                  '5h ago',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // نفس الـ Widgets اللي عندك مع التأكد من استخدام الـ Index في الـ Bottom Bar
  Widget _buildBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: darkGreen,
        unselectedItemColor: Colors.grey[400],
        currentIndex: _currentIndex, // ✅ ضروري عشان يحدد الأيقونة المنورة
        onTap: (index) =>
            setState(() => _currentIndex = index), // ✅ تحديث الحالة
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_rounded),
            label: 'Jobs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.supervised_user_circle_rounded),
            label: 'Candidates',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notification_add_rounded),
            label: 'Notification',
          ),
        ],
      ),
    );
  }

  // (باقي الـ Widgets زي _buildQuickStat و _buildApplicantItem بيفضلوا زي ما هما)
  Widget _buildQuickStat(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(18.r),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: darkGreen.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(icon, color: Colors.white, size: 22.sp),
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(color: Colors.white60, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostJobBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(22.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [navyColor, const Color(0xFF3949AB)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: navyColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Need New Talent? 🚀',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6.h),
                const Text(
                  'Post a vacancy and find your next star.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                SizedBox(height: 18.h),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const post()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: darkGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: const Text(
                    'Post Now',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.rocket_launch_rounded,
            color: Colors.white24,
            size: 80,
          ),
        ],
      ),
    );
  }

  Widget _buildApplicantItem(String name, String role, String time) {
    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: darkGreen.withOpacity(0.1),
            child: Text(
              name[0],
              style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  role,
                  style: TextStyle(color: Colors.grey[600], fontSize: 13.sp),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(color: Colors.grey[400], fontSize: 11.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {bool hasSeeAll = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 19.sp,
            fontWeight: FontWeight.w800,
            color: navyColor,
          ),
        ),
        if (hasSeeAll)
          TextButton(
            onPressed: () {},
            child: Text(
              'View All',
              style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
            ),
          ),
      ],
    );
  }
}
