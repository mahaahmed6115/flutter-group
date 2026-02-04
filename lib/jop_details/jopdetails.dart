import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../service/job_service.dart';
import 'apply_screen.dart';

class JobDetailsScreen extends StatefulWidget {
  final int jobId;

  const JobDetailsScreen({super.key, required this.jobId});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  late Future<Map<String, dynamic>> jobFuture;
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    jobFuture = JobService.getJobDetails(widget.jobId);
  }

  void _handleSave() {
    setState(() {
      isSaved = !isSaved;
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isSaved ? 'Added to Saved' : 'Removed from Saved'),
        duration: const Duration(milliseconds: 800),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1A1D3D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    const Color primaryGreen = Color(0xFF5E8D5E);
    const Color textBodyColor = Color(0xFF4A4A4A);

    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder<Map<String, dynamic>>(
        future: jobFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('No Data'));
          }

          final job = snapshot.data!;
          final logo = job['companyLogoUrl'] ?? '';
          final role = job['title'] ?? '';
          final company = job['companyName'] ?? '';
          final salary = job['salaryDisplay'] ?? '';
          final location = job['location'] ?? '';
          final description = job['description'] ?? '';
          final requirements = job['requirements'] ?? '';
          final about = job['aboutCompany'] ?? '';
          final tags = List<String>.from(job['tags'] ?? []);

          return Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: screenHeight * 0.45,
                    decoration: BoxDecoration(
                      color: primaryGreen,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/background.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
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
                                  isSaved ? Icons.bookmark : Icons.bookmark_add_outlined,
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
                          child: logo.isNotEmpty
                              ? Image.network(
                            logo.replaceFirst('localhost', '10.0.2.2'),
                            width: screenWidth * 0.12,
                            height: screenWidth * 0.12,
                          )
                              : Icon(Icons.business, size: screenWidth * 0.12, color: Colors.blue),
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        Text(
                          role,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: screenWidth * 0.065,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          company,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: screenWidth * 0.045,
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: tags.map((tag) => _buildTopTag(tag, screenWidth)).toList(),
                        ),
                        SizedBox(height: screenHeight * 0.035),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildHeaderInfo(salary, 'Salary', screenWidth),
                            _buildHeaderInfo(location, 'Location', screenWidth),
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
                  length: 4,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: const Color(0xFF1A1D3D),
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: primaryGreen,
                        indicatorWeight: 4,
                        labelStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp),
                        tabs: const [
                          Tab(text: 'Description'),
                          Tab(text: 'Requirement'),
                          Tab(text: 'About'),

                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            _buildDescriptionTab(description, screenWidth, textBodyColor),
                            _buildRequirementTab(requirements, screenWidth, textBodyColor),
                            _buildAboutTab(about, company, screenWidth, textBodyColor),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(screenWidth * 0.06, screenHeight * 0.01,
                    screenWidth * 0.06, screenHeight * 0.03),
                child: SizedBox(
                  width: double.infinity,
                  height: screenHeight * 0.08,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ApplyJobScreen(jobId: widget.jobId),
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
          );
        },
      ),
    );
  }

  // =================== Widgets التابز ===================
  Widget _buildDescriptionTab(String text, double screenWidth, Color textColor) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Text(text, style: TextStyle(color: textColor, fontSize: screenWidth * 0.037, height: 1.5)),
    );
  }

  Widget _buildRequirementTab(String text, double screenWidth, Color textColor) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Text(text, style: TextStyle(color: textColor, fontSize: screenWidth * 0.037, height: 1.5)),
    );
  }

  Widget _buildAboutTab(String text, String company, double screenWidth, Color textColor) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(screenWidth * 0.06),
      child: Text(text, style: TextStyle(color: textColor, fontSize: screenWidth * 0.037, height: 1.5)),
    );
  }



  Widget _buildReviewItem(String name, String pos, String comment, String rate, Color textColor, double screenWidth) {
    return Container(
      margin: EdgeInsets.only(bottom: screenWidth * 0.035),
      padding: EdgeInsets.all(screenWidth * 0.035),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1A1D3D),
                  fontSize: screenWidth * 0.04,
                )),
            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: screenWidth * 0.04),
                Text(' $rate', style: TextStyle(fontSize: screenWidth * 0.037)),
              ],
            ),
          ]),
          Text(pos, style: TextStyle(color: Colors.grey, fontSize: screenWidth * 0.033)),
          SizedBox(height: screenWidth * 0.02),
          Text(comment, style: TextStyle(fontSize: screenWidth * 0.037, color: textColor)),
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
          Icon(Icons.check_circle, color: const Color(0xFF5E8D5E), size: screenWidth * 0.045),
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
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: screenWidth * 0.02),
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
          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: screenWidth * 0.033),
        ),
      ],
    );
  }
}
