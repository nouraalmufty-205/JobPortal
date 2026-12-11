import 'package:flutter/material.dart';
import 'package:software/apply_form_screen.dart';
import 'package:software/company_details_screen.dart';
import 'package:software/company_details_screen.dart';
import 'package:software/job_details_widget.dart';
import 'package:software/job_details_widget.dart';

class JobDetailsScreen extends StatefulWidget {
  final String company;
  final String title;
  final String salary;
  final String location;
  final Color logoBgColor;

  const JobDetailsScreen({
    super.key,
    this.company = 'Highspeed Studios',
    this.title = 'Senior Software Engineer',
    this.salary = '\$500 - \$1,000/monthly',
    this.location = 'Medan, Indonesia',
    this.logoBgColor = const Color(0xFF1D9BF0),
  });

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  bool _isBookmarked = false;

  void _openCompanyDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CompanyDetailsScreen(
          companyName: widget.company,
          location: widget.location,
          logoBgColor: widget.logoBgColor,
        ),
      ),
    );
  }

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
                    JobDetailsTopBar(
                      isBookmarked: _isBookmarked,
                      onBack: () => Navigator.pop(context),
                      onToggleBookmark: () {
                        setState(() {
                          _isBookmarked = !_isBookmarked;
                        });
                      },
                    ),
                    const SizedBox(height: 28),

                    JobDetailsHeaderInfo(
                      company: widget.company,
                      title: widget.title,
                      logoBgColor: widget.logoBgColor,
                      onCompanyTap: _openCompanyDetails,
                    ),
                    const SizedBox(height: 30),

                    JobDetailsSubInfoChips(
                      tags: const [
                        'Fulltime',
                        'Remote Working',
                        'Comapany Details',
                      ],
                      onTagTap: (_) => _openCompanyDetails(),
                    ),
                    const SizedBox(height: 30),

                    JobDetailsSalaryLocationSection(
                      salary: widget.salary,
                      location: widget.location,
                      onLocationTap: _openCompanyDetails,
                    ),
                    const SizedBox(height: 28),

                    const JobDetailsDescriptionSection(
                      summary:
                          'Build scalable software solutions, collaborate with cross-functional teams, and maintain clean, reliable code across modern production systems.',
                      bulletPoints: [
                        'Design and ship maintainable application features',
                        'Collaborate closely with product and design teams',
                        'Write clean tests and optimize system performance',
                        'Participate in code reviews and technical planning',
                        'Troubleshoot and resolve production issues swiftly',
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            JobDetailsBottomActionBar(
              isBookmarked: _isBookmarked,
              onBookmarkTap: _openCompanyDetails,
              onApplyTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ApplyFormScreen(
                      company: widget.company,
                      title: widget.title,
                      logoBgColor: widget.logoBgColor,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
