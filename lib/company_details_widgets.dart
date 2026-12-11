import 'package:flutter/material.dart';
import 'package:software/home_widget.dart';

// 1. الهيدر العلوي (صورة المباني + overlay 375x247 + btnBack 48x48 + Company Details + companyLogo 88x88)
class CompanyDetailsHeader extends StatelessWidget {
  final Color logoBgColor;
  final VoidCallback onBack;
  final String? coverAssetPath;

  const CompanyDetailsHeader({
    super.key,
    required this.logoBgColor,
    required this.onBack,
    this.coverAssetPath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 284, // 247px للخلفية + 37px بروز الشعار لأسفل (196 + 88 = 284)
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // خلفية الصورة والتراكب (375x247)
          Container(
            width: double.infinity,
            height: 247,
            decoration: BoxDecoration(
              color: const Color(0xFF2B2D42),
              image: DecorationImage(
                // ضعي مسار الصورة هنا بدلاً من الكومنت، مثال: 'assets/images/company_bg.png'
                image: AssetImage(
                  coverAssetPath ?? /* ضعي مسار الصورة هنا */
                      'assets/backgroundHeader.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.47),
                    Colors.black.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // شريط العنوان (btnBack 48x48 + Company Details 177x30)
          Positioned(
            top: 24,
            left: 28,
            right: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: onBack,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20), // Left: 96 - (28 + 48) = 20px
                    const SizedBox(
                      width: 177,
                      height: 30,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Company Details',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            color: Color(0xFFFFFFFF),
                            height: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Icon(Icons.more_vert, color: Colors.white, size: 24),
              ],
            ),
          ),

          // شعار الشركة (companyLogo 88x88 عند Top: 196, Left: 27)
          Positioned(
            top: 196,
            left: 27,
            child: Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: logoBgColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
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
    );
  }
}

// 2. اسم الشركة والموقع والتقييم (Highspeed Studios. + Medan, Indonesia + 4.5)
class CompanyTitleRatingSection extends StatelessWidget {
  final String companyName;
  final String location;
  final String rating;

  const CompanyTitleRatingSection({
    super.key,
    required this.companyName,
    required this.location,
    this.rating = '4.5',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 27, right: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                companyName,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: Color(0xFF313131),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                location,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF000000),
                  height: 1.0,
                ),
              ),
            ],
          ),
          Column(
            children: [
              const Icon(Icons.star, color: Color(0xFFFF8A00), size: 26),
              const SizedBox(height: 4),
              Text(
                rating,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: Color(0xFFFF8A00),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 3. قسم بيانات التواصل (contact 269x208: Telephone, Email, Website)
class CompanyContactSection extends StatelessWidget {
  final String telephone;
  final String email;
  final String website;

  const CompanyContactSection({
    super.key,
    this.telephone = '+51 632 445 556',
    this.email = 'highspeedst@mail.com',
    this.website = 'highspeed.studio',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: SizedBox(
        width: 269,
        height: 208,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildContactRow(
              icon: Icons.phone_in_talk,
              label: 'Telephone',
              value: telephone,
            ),
            _buildContactRow(icon: Icons.email, label: 'Email', value: email),
            _buildContactRow(
              icon: Icons.location_on,
              label: 'Website',
              value: website,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return SizedBox(
      height: 56,
      child: Row(
        children: [
          Container(
            width: 55.26,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF4F1FA),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: const Color(0xFFE1D3FF), width: 1),
            ),
            child: Icon(icon, size: 22, color: AppColors.primaryPurple),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: AppColors.textGrey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Color(0xFF313131),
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

// 4. قسم نبذة عن الشركة (About Company 150x27 + description 320x201)
class CompanyAboutSection extends StatelessWidget {
  final String description;

  const CompanyAboutSection({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 27, right: 28),
      child: SizedBox(
        width: 320,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              width: 150,
              height: 27,
              child: Text(
                'About Company',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: Color(0xFF3D3D3D),
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 13,
                color: AppColors.textGrey,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 5. زر الوظائف المتاحة السفلي (318x64, Radius 50, #40189D)
class CompanyAvailableJobsButton extends StatelessWidget {
  final int jobsCount;
  final VoidCallback onTap;

  const CompanyAvailableJobsButton({
    super.key,
    this.jobsCount = 21,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
      child: SizedBox(
        width: 318,
        height: 64,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryPurple,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 26),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$jobsCount Available Jobs',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const Icon(Icons.chevron_right, size: 24, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
