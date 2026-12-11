import 'package:flutter/material.dart';
import 'package:software/company_details_widgets.dart';

class CompanyDetailsScreen extends StatelessWidget {
  final String companyName;
  final String location;
  final Color logoBgColor;

  const CompanyDetailsScreen({
    super.key,
    this.companyName = 'Highspeed Studios.',
    this.location = 'Medan, Indonesia',
    this.logoBgColor = const Color(0xFF1D9BF0),
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. الهيدر العلوي (اتركي coverAssetPath فارغاً أو ضعي مسار صورتك لاحقاً)
                    CompanyDetailsHeader(
                      logoBgColor: logoBgColor,
                      coverAssetPath:
                          null, // مثال: 'assets/images/company_bg.png'
                      onBack: () => Navigator.pop(context),
                    ),
                    const SizedBox(height: 22),

                    // 2. اسم الشركة والموقع والتقييم
                    CompanyTitleRatingSection(
                      companyName: companyName,
                      location: location,
                      rating: '4.5',
                    ),
                    const SizedBox(height: 36),

                    // 3. بيانات التواصل (Telephone, Email, Website)
                    const CompanyContactSection(
                      telephone: '+51 632 445 556',
                      email: 'highspeedst@mail.com',
                      website: 'highspeed.studio',
                    ),
                    const SizedBox(height: 40),

                    // 4. نبذة عن الشركة
                    const CompanyAboutSection(
                      description:
                          'Highspeed Studios is a forward-thinking technology and software engineering studio dedicated to building scalable digital products, intuitive mobile experiences, and modern cloud solutions for global partners.',
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // 5. زر الوظائف المتاحة السفلي (21 Available Jobs)
            CompanyAvailableJobsButton(
              jobsCount: 21,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
