import 'package:flutter/material.dart';
import 'package:software/account_screen.dart';
import 'package:software/home_widget.dart';
import 'package:software/interviews_screen.dart';
import 'package:software/job_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final int _selectedNavIndex = 0;

  void _openJobDetails(
    BuildContext context, {
    required String company,
    required String title,
    required String salary,
    required String location,
    required Color logoBgColor,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JobDetailsScreen(
          company: company,
          title: title,
          salary: salary,
          location: location,
          logoBgColor: logoBgColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeaderSection(),
              const SizedBox(height: 16),
              const StatsCardsSection(),
              const SizedBox(height: 28),
              const CategoriesSection(),
              const SizedBox(height: 28),
              const RecommendedJobsSection(),
              const SizedBox(height: 28),
              RecentJobsSection(
                onJobTap: (company, title, salary, location, logoBgColor) {
                  _openJobDetails(
                    context,
                    company: company,
                    title: title,
                    salary: salary,
                    location: location,
                    logoBgColor: logoBgColor,
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _selectedNavIndex,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const InterviewsScreen()),
            );
          }
        },
        onAccountTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AccountScreen()),
          );
        },
      ),
    );
  }
}
