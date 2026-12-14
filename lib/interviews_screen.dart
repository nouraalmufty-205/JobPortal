import 'package:flutter/material.dart';
import 'package:software/account_screen.dart';
import 'package:software/interviews_widgets.dart';
import 'package:software/job_details_screen.dart';

class InterviewsScreen extends StatefulWidget {
  const InterviewsScreen({super.key});

  @override
  State<InterviewsScreen> createState() => _InterviewsScreenState();
}

class _InterviewsScreenState extends State<InterviewsScreen> {
  bool _isUpcomingSelected = true;

  final List<InterviewItemModel> _upcomingInterviews = const [
    InterviewItemModel(
      role: 'Senior Software Engineer',
      company: 'Highspeed Studios',
      statusLabel: 'New',
      isNewStatus: true,
      dateTime: 'Tue, 24 Nov · 10:30 AM',
      callType: 'Video Call',
      isPrimaryAction: true,
    ),
    InterviewItemModel(
      role: 'Database Engineer',
      company: 'Junior Opus Corp',
      statusLabel: 'Confirmed',
      isNewStatus: false,
      dateTime: 'Fri, 27 Nov · 02:30 PM',
      callType: 'Video Call',
      isPrimaryAction: false,
    ),
  ];

  final List<InterviewItemModel> _pastInterviews = const [
    InterviewItemModel(
      role: 'UI/UX Designer',
      company: 'Lunar Djaja Corp.',
      statusLabel: 'Completed',
      isNewStatus: false,
      dateTime: 'Mon, 16 Nov · 01:00 PM',
      callType: 'Video Call',
      isPrimaryAction: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<InterviewItemModel> currentList = _isUpcomingSelected
        ? _upcomingInterviews
        : _pastInterviews;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FB),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const InterviewsTopHeader(invitationsCount: 1),
              Transform.translate(
                offset: const Offset(0, -24),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        InterviewsFilterTabs(
                          isUpcomingSelected: _isUpcomingSelected,
                          onTabChanged: (upcoming) {
                            setState(() {
                              _isUpcomingSelected = upcoming;
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: currentList.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final item = currentList[index];
                            return InterviewScheduleCard(
                              item: item,
                              onViewDetails: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => JobDetailsScreen(
                                      company: item.company,
                                      title: item.role,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: InterviewsBottomNavBar(
        currentIndex: 1,
        badgeCount: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const AccountScreen()),
            );
          }
        },
      ),
    );
  }
}
