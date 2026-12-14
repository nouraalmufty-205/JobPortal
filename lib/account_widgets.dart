import 'package:flutter/material.dart';
import 'package:software/home_widget.dart';

class AccountProfileHeader extends StatelessWidget {
  final String name;
  final String role;
  final String bio;
  final String? coverAssetPath;
  final String? avatarAssetPath;

  const AccountProfileHeader({
    super.key,
    required this.name,
    required this.role,
    required this.bio,
    this.coverAssetPath,
    this.avatarAssetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 284,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: double.infinity,
                height: 227,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  image: DecorationImage(
                    image: AssetImage(coverAssetPath ?? 'assets/cover.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(color: Colors.black.withValues(alpha: 0.35)),
              ),
              Positioned(
                top: 28,
                left: 28,
                right: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    SizedBox(width: 24),
                    SizedBox(
                      width: 86,
                      height: 30,
                      child: Center(
                        child: Text(
                          'Account',
                          textAlign: TextAlign.center,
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
                    Icon(Icons.more_vert, color: Colors.white, size: 24),
                  ],
                ),
              ),
              Positioned(
                top: 170,
                child: Container(
                  width: 114,
                  height: 114,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE1D3FF),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: const Color(0xFFFFFFFF),
                      width: 6,
                    ),
                    image: DecorationImage(
                      image: AssetImage(
                        avatarAssetPath ?? 'assets/profilepic.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: 180,
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: Color(0xFF000000),
              height: 1.0,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          role,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: AppColors.textGrey,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 315,
          height: 42,
          child: Text(
            bio,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Color(0xFF000000),
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class AccountContactButtonsRow extends StatelessWidget {
  const AccountContactButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 259,
        height: 68,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildCircleAction(
              width: 68,
              height: 68,
              icon: Icons.phone_in_talk,
              onTap: () {},
            ),
            _buildCircleAction(
              width: 67.11,
              height: 68,
              icon: Icons.email,
              onTap: () {},
            ),
            _buildCircleAction(
              width: 68,
              height: 68,
              icon: Icons.location_on,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircleAction({
    required double width,
    required double height,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(35),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFFF4F1FA),
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: const Color(0xFFE1D3FF), width: 1),
        ),
        child: Icon(icon, size: 22, color: AppColors.primaryPurple),
      ),
    );
  }
}

class AccountResumeBannerCard extends StatelessWidget {
  final String title;
  final String fileName;
  final VoidCallback onMoreTap;

  const AccountResumeBannerCard({
    super.key,
    this.title = 'My Resume',
    this.fileName = 'david_resume.pdf',
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        width: 319,
        height: 84,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColors.primaryPurple,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  fileName,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: onMoreTap,
              icon: const Icon(Icons.more_vert, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class AccountSkillsSection extends StatelessWidget {
  const AccountSkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_SkillItemData> skills = const [
      _SkillItemData(
        name: 'PHP',
        percentage: 0.86,
        label: '86%',
        color: Color(0xFFFF8A00),
      ),
      _SkillItemData(
        name: 'Java',
        percentage: 0.48,
        label: '48%',
        color: Color(0xFF2AB251),
      ),
      _SkillItemData(
        name: 'MySQL',
        percentage: 0.56,
        label: '56%',
        color: Color(0xFF1D9BF0),
      ),
      _SkillItemData(
        name: 'React N',
        percentage: 0.34,
        label: '34%',
        color: Color(0xFFE91E63),
      ),
      _SkillItemData(
        name: 'CSS',
        percentage: 0.86,
        label: '86%',
        color: Color(0xFF40189D),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: SizedBox(
        width: 319,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              width: 36,
              height: 27,
              child: Text(
                'Skill',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: Color(0xFF3D3D3D),
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(height: 19),
            SizedBox(
              width: 319,
              child: Wrap(
                spacing: 20,
                runSpacing: 22,
                children: skills.map((skill) {
                  return Container(
                    width: 93,
                    height: 138,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAE4F6),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 49,
                          height: 49,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 49,
                                height: 49,
                                child: CircularProgressIndicator(
                                  value: skill.percentage,
                                  strokeWidth: 6,
                                  backgroundColor: const Color(0xFFD6CEE8),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    skill.color,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 30,
                                height: 21,
                                child: Center(
                                  child: Text(
                                    skill.label,
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xFF2E2E2E),
                                      height: 1.0,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          skill.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                            color: Color(0xFF313131),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillItemData {
  final String name;
  final double percentage;
  final String label;
  final Color color;

  const _SkillItemData({
    required this.name,
    required this.percentage,
    required this.label,
    required this.color,
  });
}

class AccountBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AccountBottomNavBar({
    super.key,
    this.currentIndex = 2,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<_AccountNavItem> items = const [
      _AccountNavItem(label: 'Home', icon: Icons.home_outlined),
      _AccountNavItem(label: 'Interviews', icon: Icons.description_outlined),
      _AccountNavItem(label: 'Account', icon: Icons.person_outline),
    ];

    return Container(
      width: double.infinity,
      height: 71,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final bool isSelected = index == currentIndex;
          final Color activeColor = isSelected
              ? AppColors.primaryPurple
              : const Color(0xFFB0B0B0);

          return Expanded(
            child: InkWell(
              onTap: () => onTap(index),
              child: SizedBox(
                height: 71,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(items[index].icon, size: 24, color: activeColor),
                    const SizedBox(height: 4),
                    Text(
                      items[index].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: isSelected
                            ? FontWeight.w500
                            : FontWeight.w400,
                        fontSize: 11,
                        color: activeColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _AccountNavItem {
  final String label;
  final IconData icon;

  const _AccountNavItem({required this.label, required this.icon});
}
