import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/organization/cvclassification.dart'
    show CVClassificationScreen;
import 'package:hireup/sign_in_screens/login.dart';

class CompanyMenu {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        const Color themeGreen = Color(0xff35CA60);
        const Color darkGreen = Color(0xFF0B6A4D);

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 70.h, 20.w, 20.h),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Recruitment Team',
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1A1D3D),
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'HireUP for Business',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(width: 5.w),
                            Icon(
                              Icons.verified,
                              color: themeGreen,
                              size: 16.sp,
                            ),
                          ],
                        ),
                        SizedBox(height: 25.h),

                        // --- القائمة ---
                        _buildItem(
                          context,
                          Icons.business_outlined,
                          'Company Info',
                          onTap: () => Navigator.pop(context),
                        ),

                        _buildItem(
                          context,
                          Icons.list_alt_rounded,
                          'Manage My Jobs',
                          onTap: () => Navigator.pop(context),
                        ),

                        _buildItem(
                          context,
                          Icons.auto_awesome_outlined,
                          'CV Classifications',
                          isAI: true,
                          onTap: () {
                            Navigator.pop(
                              context,
                            ); // بنقفل المنيو الأول [cite: 1, 19]
                            // ✅ التوجيه لصفحة الـ AI اللي لسه عاملينها
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const CVClassificationScreen(),
                              ),
                            );
                            // الانتقال لصفحة الـ AI قريباً
                          },
                        ),

                        _buildItem(
                          context,
                          Icons.subscriptions_outlined,
                          'Company Subscription',
                          onTap: () => Navigator.pop(context),
                        ),

                        _buildItem(
                          context,
                          Icons.help_outline_rounded,
                          'Help Center',
                          onTap: () => Navigator.pop(context),
                        ),

                        _buildItem(
                          context,
                          Icons.settings_outlined,
                          'Account Settings',
                          onTap: () => Navigator.pop(context),
                        ),

                        _buildItem(
                          context,
                          Icons.logout,
                          'Logout',
                          isLogout: true,
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Login(),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
                // صورة اللوجو
                Positioned(
                  top: -50.h,
                  child: Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4.w),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10.r,
                        ),
                      ],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/Ellipse.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // زر الإغلاق
                Positioned(
                  top: 15.h,
                  right: 15.w,
                  child: IconButton(
                    icon: Icon(Icons.close, color: Colors.grey, size: 20.sp),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildItem(
    BuildContext context,
    IconData icon,
    String title, {
    bool isLogout = false,
    bool isAI = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isLogout
              ? Colors.red.withOpacity(0.1)
              : (isAI
                    ? const Color(0xff35CA60).withOpacity(0.1)
                    : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          icon,
          size: 20.sp,
          color: isLogout
              ? Colors.red
              : (isAI ? const Color(0xff35CA60) : Colors.grey.shade700),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: isAI ? FontWeight.bold : FontWeight.w500,
          color: isLogout ? Colors.red : const Color(0xFF1A1D3D),
        ),
      ),
      trailing: isLogout
          ? null
          : Icon(Icons.arrow_forward_ios, size: 12.sp, color: Colors.grey),
      onTap: onTap,
    );
  }
}
