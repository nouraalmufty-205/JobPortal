import 'package:flutter/material.dart';
import 'package:software/home_widget.dart';

// 1. الشريط العلوي (btnBack 48x48 + Details + أيقونة الحفظ)
class JobDetailsTopBar extends StatelessWidget {
  final bool isBookmarked;
  final VoidCallback onBack;
  final VoidCallback onToggleBookmark;

  const JobDetailsTopBar({
    super.key,
    required this.isBookmarked,
    required this.onBack,
    required this.onToggleBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 28, right: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // btnBack (48x48)
              InkWell(
                onTap: onBack,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFF0F0F0),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 22,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              const SizedBox(width: 29),
              const SizedBox(
                width: 71,
                height: 30,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Details',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      color: Color(0xFF000000),
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: onToggleBookmark,
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              size: 26,
              color: isBookmarked
                  ? AppColors.primaryPurple
                  : AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// 2. بيانات الوظيفة (title 314x88) وشعار الشركة (companyLogo 88x88)
class JobDetailsHeaderInfo extends StatelessWidget {
  final String company;
  final String title;
  final Color logoBgColor;
  final VoidCallback? onCompanyTap;

  const JobDetailsHeaderInfo({
    super.key,
    required this.company,
    required this.title,
    required this.logoBgColor,
    this.onCompanyTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: SizedBox(
        height: 88,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: onCompanyTap,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      company,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: AppColors.textGrey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: 205,
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Color(0xFF313131),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // companyLogo (88x88)
            GestureDetector(
              onTap: onCompanyTap,
              child: Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: logoBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.donut_large,
                  color: Colors.white,
                  size: 48,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. شارات المعلومات الفرعية (subInfo: Fulltime, Remote Working, Hourly)
class JobDetailsSubInfoChips extends StatelessWidget {
  final List<String> tags;
  final ValueChanged<String>? onTagTap;

  const JobDetailsSubInfoChips({
    super.key,
    this.tags = const ['Fulltime', 'Remote Working', 'Company Details'],
    this.onTagTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 29),
      child: SizedBox(
        height: 44,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: tags.map((tag) {
              return InkWell(
                onTap: onTagTap != null ? () => onTagTap!(tag) : null,
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  height: 44,
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: const Color(0xFFE1D3FF),
                      width: 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tag,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      color: AppColors.primaryPurple,
                      height: 1.0,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// 4. قسم الراتب والموقع (salary&loc 319x178)
class JobDetailsSalaryLocationSection extends StatelessWidget {
  final String salary;
  final String location;
  final VoidCallback? onLocationTap;

  const JobDetailsSalaryLocationSection({
    super.key,
    required this.salary,
    required this.location,
    this.onLocationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        width: 319,
        height: 178,
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Salary (266x61)
            Row(
              children: [
                Container(
                  width: 61,
                  height: 61,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE1D3FF),
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: const Icon(
                    Icons.monetization_on_outlined,
                    size: 28,
                    color: AppColors.primaryPurple,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Salary',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: AppColors.textGrey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      salary,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // Location (bag 31x31 inside background 61x61, Radius 35)
            InkWell(
              onTap: onLocationTap,
              borderRadius: BorderRadius.circular(35),
              child: Row(
                children: [
                  Container(
                    width: 61,
                    height: 61,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE1D3FF),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: const Center(
                      child: SizedBox(
                        width: 31,
                        height: 31,
                        child: Icon(
                          Icons.work_outline,
                          size: 26,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Location',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: AppColors.textGrey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        location,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 5. قسم وصف الوظيفة (description 319x256)
class JobDetailsDescriptionSection extends StatelessWidget {
  final String summary;
  final List<String> bulletPoints;

  const JobDetailsDescriptionSection({
    super.key,
    required this.summary,
    required this.bulletPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: SizedBox(
        width: 319,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Job Description',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              summary,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 13,
                color: AppColors.textGrey,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            ...bulletPoints.map((point) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: AppColors.primaryPurple,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        point,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// 6. شريط الإجراء السفلي (Bookmark/History 80x64 + btnApply 226x64, Radius 50)
class JobDetailsBottomActionBar extends StatelessWidget {
  final bool isBookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback onApplyTap;

  const JobDetailsBottomActionBar({
    super.key,
    required this.isBookmarked,
    required this.onBookmarkTap,
    required this.onApplyTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 29, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // الزر الأيسر السفلي (80x64, #EAEAEA, Radius 50)
          InkWell(
            onTap: onBookmarkTap,
            borderRadius: BorderRadius.circular(50),
            child: Container(
              width: 80,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFEAEAEA),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Icon(
                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                size: 26,
                color: AppColors.primaryPurple,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // زر التقديم btnApply (226x64, #40189D, Radius 50)
          Expanded(
            child: SizedBox(
              width: 226,
              height: 64,
              child: ElevatedButton(
                onPressed: onApplyTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryPurple,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: const Text(
                  'APPLY JOB',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
