import 'package:flutter/material.dart';
import 'package:software/home_widget.dart';
import 'package:software/job_details_screen.dart';
import 'package:software/searchwidget.dart';
import 'package:software/searchwidget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController(
    text: 'Designer',
  );

  final List<String> _activeFilters = [
    'Fulltime',
    'London',
    'Remote Working',
    'Hourly',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openJobDetails({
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
          salary: '$salary/monthly',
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
              // 1. مربع البحث مع سهم الرجوع وزر المسح
              SearchScreenTopBar(
                controller: _searchController,
                onClear: () {
                  setState(() {
                    _searchController.clear();
                  });
                },
              ),
              const SizedBox(height: 20),

              // 2. Results + 45 Job founded + زر الفلتر
              SearchResultsHeader(resultsCount: 45, onFilterTap: () {}),
              const SizedBox(height: 25),

              // 3. شرائح الفلاتر (Fulltime, London, Remote Working, Hourly)
              if (_activeFilters.isNotEmpty) ...[
                SearchFilterChipsSection(
                  filters: _activeFilters,
                  onRemoveFilter: (filter) {
                    setState(() {
                      _activeFilters.remove(filter);
                      if (_activeFilters.isEmpty) {
                        Navigator.pop(context);
                      }
                    });
                  },
                ),
                const SizedBox(height: 30),
              ],

              // 4. قائمة نتائج الوظائف (الضغط على Senior Software Engineer يفتح التفاصيل)
              GestureDetector(
                onTap: () => _openJobDetails(
                  company: 'Darkseer Studios',
                  title: 'Senior Software Engineer',
                  salary: '\$500 - \$1,000',
                  location: 'Medan, Indonesia',
                  logoBgColor: const Color(0xFF4A4A4A),
                ),
                child: const SearchJobResultCard(
                  company: 'Darkseer Studios',
                  title: 'Senior Software Engineer',
                  salary: '\$500 - \$1,000',
                  location: 'Medan, Indonesia',
                  iconBgColor: Color(0xFF4A4A4A),
                ),
              ),
              GestureDetector(
                onTap: () => _openJobDetails(
                  company: 'Lunar Djaja Corp.',
                  title: 'Database Engineer',
                  salary: '\$500 - \$1,000',
                  location: 'London, United Kingdom',
                  logoBgColor: const Color(0xFF5E35B1),
                ),
                child: const SearchJobResultCard(
                  company: 'Lunar Djaja Corp.',
                  title: 'Database Engineer',
                  salary: '\$500 - \$1,000',
                  location: 'London, United Kingdom',
                  iconBgColor: Color(0xFF5E35B1),
                ),
              ),
              GestureDetector(
                onTap: () => _openJobDetails(
                  company: 'Highspeed Studios',
                  title: 'Junior Software Engineer',
                  salary: '\$500 - \$1,000',
                  location: 'Jakarta, Indonesia',
                  logoBgColor: const Color(0xFFE65100),
                ),
                child: const SearchJobResultCard(
                  company: 'Highspeed Studios',
                  title: 'Junior Software Engineer',
                  salary: '\$500 - \$1,000',
                  location: 'Jakarta, Indonesia',
                  iconBgColor: Color(0xFFE65100),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
