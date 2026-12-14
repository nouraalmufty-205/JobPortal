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
                    CompanyDetailsHeader(
                      logoBgColor: logoBgColor,
                      coverAssetPath:
                          null,
                      onBack: () => Navigator.pop(context),
                    ),
                    const SizedBox(height: 22),

                    CompanyTitleRatingSection(
                      companyName: companyName,
                      location: location,
                      rating: '4.5',
                    ),
                    const SizedBox(height: 36),

                    const CompanyContactSection(
                      telephone: '+51 632 445 556',
                      email: 'highspeedst@mail.com',
                      website: 'highspeed.studio',
                    ),
                    const SizedBox(height: 40),

                    const CompanyAboutSection(
                      description:
                          'Highspeed Studios is a forward-thinking technology and software engineering studio dedicated to building scalable digital products, intuitive mobile experiences, and modern cloud solutions for global partners.',
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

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
