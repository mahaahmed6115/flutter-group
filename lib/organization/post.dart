import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class post extends StatefulWidget {
  const post({super.key});

  @override
  State<post> createState() => _postState();
}

class _postState extends State<post> {
  final _formKey = GlobalKey<FormState>();

  // المتغيرات الخاصة بالوظيفة
  String _selectedJobType = 'Full-Time';
  String _selectedExperience = 'Junior';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1A1D3D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Post a Vacancy',
          style: TextStyle(
            color: const Color(0xFF1A1D3D),
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // قسم تفاصيل الوظيفة
              _buildSectionTitle('Job Details'),
              SizedBox(height: 15.h),
              _buildInputField(
                label: 'Job Title',
                hint: 'e.g. Senior Flutter Developer',
                icon: Icons.work_outline_rounded,
              ),
              SizedBox(height: 20.h),

              // Row لاختيار نوع الوظيفة والخبرة
              Row(
                children: [
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Job Type',
                      value: _selectedJobType,
                      items: ['Full-Time', 'Part-Time', 'Remote', 'Contract'],
                      onChanged: (v) => setState(() => _selectedJobType = v!),
                    ),
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Experience',
                      value: _selectedExperience,
                      items: ['Intern', 'Junior', 'Mid-Level', 'Senior'],
                      onChanged: (v) =>
                          setState(() => _selectedExperience = v!),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),

              _buildInputField(
                label: 'Salary Range',
                hint: 'e.g. \$5000 - \$8000 / month',
                icon: Icons.monetization_on_outlined,
              ),
              SizedBox(height: 30.h),

              // قسم المتطلبات
              _buildSectionTitle('Requirements'),
              SizedBox(height: 15.h),
              _buildInputField(
                label: 'Job Description',
                hint: 'Describe the responsibilities and daily tasks...',
                icon: Icons.description_outlined,
                maxLines: 5,
              ),
              SizedBox(height: 40.h),

              // زر الإطلاق
              _buildSubmitButton(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  /// عنوان كل قسم
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF1A1D3D),
      ),
    );
  }

  /// حقل نصي للمدخلات
  Widget _buildInputField({
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFF1A3263), size: 20.sp),
            hintText: hint,
            hintStyle: TextStyle(fontSize: 13.sp, color: Colors.grey[400]),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: const BorderSide(
                color: Color(0xFF1A3263),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Dropdown للحقل القابل للاختيار
  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  /// زر إرسال الوظيفة
  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 60.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: const LinearGradient(
          colors: [Color(0xFF005461), Color(0xFF2A2E5D)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(0, 15, 15, 18).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Job Posted Successfully! 🚀')),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
        ),
        child: Text(
          'Post Vacancy Now',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
