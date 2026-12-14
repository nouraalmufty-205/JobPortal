import 'package:flutter/material.dart';
import 'package:software/account_widgets.dart';
import 'package:software/interviews_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final int _selectedNavIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AccountProfileHeader(
                  name: 'Henry Kanwil',
                  role: 'Programmer',
                  bio:
                      'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu',
                  coverAssetPath: null,
                  avatarAssetPath: null,
                ),
                const SizedBox(height: 24),
                const AccountContactButtonsRow(),
                const SizedBox(height: 26),
                AccountResumeBannerCard(
                  title: 'My Resume',
                  fileName: 'david_resume.pdf',
                  onMoreTap: () {},
                ),
                const SizedBox(height: 28),
                const AccountSkillsSection(),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AccountBottomNavBar(
        currentIndex: _selectedNavIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const InterviewsScreen()),
            );
          }
        },
      ),
    );
  }
}
