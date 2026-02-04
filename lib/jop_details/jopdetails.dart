import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hireup/jop_details/apply_screen.dart';
import 'package:hireup/main.dart'; // عشان themeNotifier

class JobDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> job;

  const JobDetailsScreen({super.key, required this.job});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  bool isSaved = false;

  void _handleSave() {
    setState(() {
      isSaved = !isSaved;
    });

    // بنعرف حالة الدارك مود عشان نظبط لون الرسالة
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isSaved ? 'Added to Saved' : 'Removed from Saved',
          // لو دارك مود نخلي النص أسود عشان يبان فوق الخلفية البيضا
          style: TextStyle(
            color: isDark ? Colors.black : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        duration: const Duration(milliseconds: 1500),
        behavior: SnackBarBehavior.floating,
        // التعديل المهم هنا: لو دارك مود نخلي الخلفية بيضا، لو لأ نرجع للونك الأصلي
        backgroundColor: isDark ? Colors.white : const Color(0xFF1A1D3D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    const Color primaryGreen = Color(0xFF5E8D5E);

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, _) {
        bool isDark;
        if (currentMode == ThemeMode.system) {
          isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
        } else {
          isDark = currentMode == ThemeMode.dark;
        }

        final scaffoldBg = isDark ? const Color(0xFF121212) : Colors.white;
        final primaryTextColor = isDark
            ? Colors.white
            : const Color(0xFF1A1D3D);
        final textBodyColor = isDark ? Colors.white70 : const Color(0xFF4A4A4A);

        return Scaffold(
          backgroundColor: scaffoldBg,
          body: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: screenHeight * 0.45,
                    decoration: const BoxDecoration(
                      color: primaryGreen,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      image: DecorationImage(
                        image: AssetImage('assets/images/background.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.03,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white,
                                  size: screenWidth * 0.06,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                              IconButton(
                                icon: Icon(
                                  isSaved
                                      ? Icons.bookmark
                                      : Icons.bookmark_add_outlined,
                                  color: isSaved ? Colors.yellow : Colors.white,
                                  size: screenWidth * 0.07,
                                ),
                                onPressed: _handleSave,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        Container(
                          padding: EdgeInsets.all(screenWidth * 0.03),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            widget.job['logo'] ?? Icons.facebook,
                            size: screenWidth * 0.12,
                            color: const Color(0xFF1877F2),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        Text(
                          widget.job['role'],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.065,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.job['company'],
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: screenWidth * 0.045,
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTopTag('Design', screenWidth),
                            _buildTopTag('Full-Time', screenWidth),
                            _buildTopTag('Senior', screenWidth),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.035),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildHeaderInfo(
                              widget.job['salary'],
                              'Salary',
                              screenWidth,
                            ),
                            _buildHeaderInfo(
                              widget.job['location'],
                              'Location',
                              screenWidth,
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.01),
                      ],
                    ),
                  ),
                ],
              ),
              Expanded(
                child: DefaultTabController(
                  length: 3,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: primaryTextColor,
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: primaryGreen,
                        indicatorWeight: 4,
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                        tabs: const [
                          Tab(text: 'Description'),
                          Tab(text: 'Requirement'),
                          Tab(text: 'About'),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            _buildDescriptionTab(
                              textBodyColor,
                              primaryTextColor,
                              screenWidth,
                            ),
                            _buildRequirementTab(
                              textBodyColor,
                              primaryTextColor,
                              screenWidth,
                            ),
                            _buildAboutTab(
                              textBodyColor,
                              primaryTextColor,
                              screenWidth,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  screenWidth * 0.06,
                  screenHeight * 0.01,
                  screenWidth * 0.06,
                  screenHeight * 0.03,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: screenHeight * 0.08,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ApplyJobScreen(job: widget.job),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      'Apply Now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDescriptionTab(
    Color textColor,
    Color titleColor,
    double screenWidth,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Job Summary',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.045,
              color: titleColor,
            ),
          ),
          SizedBox(height: screenWidth * 0.02),
          Text(
            'We are the teams who create all of Facebook\'s products used by billions of people around the world.',
            style: TextStyle(
              color: textColor,
              height: 1.5,
              fontSize: screenWidth * 0.037,
            ),
          ),
          SizedBox(height: screenWidth * 0.04),
          Text(
            'Responsibilities:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.042,
              color: titleColor,
            ),
          ),
          SizedBox(height: screenWidth * 0.02),
          _buildBulletPoint(
            'Full stack web/mobile application development.',
            textColor,
            screenWidth,
          ),
          _buildBulletPoint(
            'Create consumer products and features using Hack.',
            textColor,
            screenWidth,
          ),
          _buildBulletPoint(
            'Implement interfaces using XHTML, CSS, and JS.',
            textColor,
            screenWidth,
          ),
        ],
      ),
    );
  }

  Widget _buildRequirementTab(
    Color textColor,
    Color titleColor,
    double screenWidth,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Qualifications',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.045,
              color: titleColor,
            ),
          ),
          SizedBox(height: screenWidth * 0.03),
          _buildBulletPoint(
            'Bachelor\'s degree in Computer Science or equivalent.',
            textColor,
            screenWidth,
          ),
          _buildBulletPoint(
            '3+ years of experience with Software Engineer roles.',
            textColor,
            screenWidth,
          ),
          _buildBulletPoint(
            'Strong understanding of Software Design Patterns.',
            textColor,
            screenWidth,
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab(Color textColor, Color titleColor, double screenWidth) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About ${widget.job['company']}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.045,
              color: titleColor,
            ),
          ),
          SizedBox(height: screenWidth * 0.02),
          Text(
            'Our company is a global leader in tech innovation, providing a creative environment where everyone can grow.',
            style: TextStyle(
              color: textColor,
              height: 1.6,
              fontSize: screenWidth * 0.037,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text, Color textColor, double screenWidth) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenWidth * 0.015),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: const Color(0xFF5E8D5E),
            size: screenWidth * 0.045,
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: screenWidth * 0.037,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopTag(String label, double screenWidth) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.015),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenWidth * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: screenWidth * 0.033,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildHeaderInfo(String value, String label, double screenWidth) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.04,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: screenWidth * 0.033,
          ),
        ),
      ],
    );
  }
}
