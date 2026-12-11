import 'package:flutter/material.dart';
import 'company_login_screen.dart';
import 'role_selection_card.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 47),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 119,
                      height: 119,
                      decoration: BoxDecoration(
                        color: const Color(0xFF40189D),
                        borderRadius: BorderRadius.circular(60),
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/Group 8.png',
                          width: 75,
                          height: 75,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 19),
                    const Text(
                      'Jobie',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF212121),
                        height: 1.2,
                      ),
                    ),
                    const Text(
                      'Job Portal iOS App',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF4A4A4A),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 93),
              const Text(
                'Continue as',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4A4A4A),
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 25),
              RoleSelectionCard(
                title: 'JOB SEEKERS',
                subtitle: 'Finding a job here never been easier than before',
                imagePath: 'assets/image-2.png',
                onTap: () {},
              ),
              const SizedBox(height: 25),
              RoleSelectionCard(
                title: 'COMPANY',
                subtitle: 'Let’s recruit your great candidate faster here',
                imagePath: 'assets/image.png',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CompanyLoginScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
