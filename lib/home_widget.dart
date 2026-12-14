import 'package:flutter/material.dart';
import 'package:software/search_screen.dart';

class AppColors {
  static const Color primaryPurple = Color(0xFF40189D);
  static const Color secondaryPurple = Color(0xFF572AC1);
  static const Color interviewBlue = Color(0xFF1D9BF0);
  static const Color backgroundLight = Color(0xFFF8F9FD);
  static const Color textDark = Color(0xFF212121);
  static const Color textSection = Color(0xFF3D3D3D);
  static const Color textGrey = Color(0xFF757575);
  static const Color borderGrey = Color(0xFFE4E0EC);
}

class HomeHeaderSection extends StatelessWidget {
  const HomeHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 215,
      child: Stack(
        children: [
          ClipPath(
            clipper: _HeaderCurveClipper(),
            child: Container(
              height: 185,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.primaryPurple, AppColors.secondaryPurple],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16, left: 28, right: 28),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Good Morning',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Colors.white,
                        height: 1.0,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Henry Kanwil',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                        color: Colors.white,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: Colors.white24,
                    image: const DecorationImage(
                      image: AssetImage('assets/profilepic.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 98,
            left: 28,
            right: 28,
            child: Container(
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: TextField(
                readOnly: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
                decoration: const InputDecoration(
                  hintText: 'Search job here...',
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Color(0xFF9E9E9E),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Color(0xFF9E9E9E),
                    size: 22,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 28);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 18,
      size.width,
      size.height - 28,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class StatsCardsSection extends StatelessWidget {
  const StatsCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Expanded(
            child: _StatCardItem(
              count: '29',
              label: 'Jobs Applied',
              backgroundColor: AppColors.primaryPurple,
              watermarkIcon: Icons.check_circle_outline,
            ),
          ),
          SizedBox(width: 19),
          Expanded(
            child: _StatCardItem(
              count: '3',
              label: 'Interviews',
              backgroundColor: AppColors.interviewBlue,
              watermarkIcon: Icons.help_outline,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCardItem extends StatelessWidget {
  final String count;
  final String label;
  final Color backgroundColor;
  final IconData watermarkIcon;

  const _StatCardItem({
    required this.count,
    required this.label,
    required this.backgroundColor,
    required this.watermarkIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 169,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            offset: const Offset(0, 8),
            blurRadius: 12,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15,
            bottom: -15,
            child: Icon(
              watermarkIcon,
              size: 110,
              color: Colors.white.withValues(alpha: 0.12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  count,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w700,
                    fontSize: 34,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.white,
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

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<IconData> categoryIcons = [
      Icons.bolt_outlined,
      Icons.edit_outlined,
      Icons.hub_outlined,
      Icons.translate_outlined,
      Icons.code,
      Icons.dns_outlined,
      Icons.build_outlined,
      Icons.more_horiz,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Categories',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: AppColors.textSection,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categoryIcons.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 14,
              crossAxisSpacing: 13,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.borderGrey, width: 1),
                  ),
                  child: Icon(
                    categoryIcons[index],
                    size: 24,
                    color: AppColors.primaryPurple,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RecommendedJobsSection extends StatelessWidget {
  const RecommendedJobsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recomended Jobs',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: AppColors.textSection,
                  height: 1.0,
                ),
              ),
              Row(
                children: [
                  _buildDot(isActive: false),
                  const SizedBox(width: 4),
                  _buildDot(isActive: false),
                  const SizedBox(width: 4),
                  _buildDot(isActive: true),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 112,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 28, right: 16),
            children: const [
              _RecommendedJobCard(
                title: 'Software Engineer',
                location: 'Jakarta, Indonesia',
                salary: '\$500 - \$1,000',
                logoColor: Color(0xFF212121),
              ),
              SizedBox(width: 16),
              _RecommendedJobCard(
                title: 'UI/UX Designer',
                location: 'Bandung, Indonesia',
                salary: '\$600 - \$1,200',
                logoColor: Color(0xFFB71C1C),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDot({required bool isActive}) {
    return Container(
      width: isActive ? 18 : 6,
      height: 5,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryPurple : const Color(0xFFD1C4E9),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _RecommendedJobCard extends StatelessWidget {
  final String title;
  final String location;
  final String salary;
  final Color logoColor;

  const _RecommendedJobCard({
    required this.title,
    required this.location,
    required this.salary,
    required this.logoColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 283,
      height: 109,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: logoColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.donut_large,
              color: Color(0xFF66BB6A),
              size: 40,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppColors.textDark,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  location,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: AppColors.textDark,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(
                      Icons.monetization_on_outlined,
                      size: 18,
                      color: AppColors.primaryPurple,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      salary,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: AppColors.primaryPurple,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RecentJobsSection extends StatelessWidget {
  final void Function(
    String company,
    String title,
    String salary,
    String location,
    Color logoBgColor,
  )?
  onJobTap;

  const RecentJobsSection({super.key, this.onJobTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Jobs',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: AppColors.textSection,
                  height: 1.0,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'More',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _RecentJobItem(
            company: 'Highspeed Studios',
            title: 'Junior Software Engineer',
            salary: '\$500 - \$1,000',
            location: 'Jakarta, Indonesia',
            iconBgColor: const Color(0xFFE65100),
            onTap: () => onJobTap?.call(
              'Highspeed Studios',
              'Junior Software Engineer',
              '\$500 - \$1,000',
              'Jakarta, Indonesia',
              const Color(0xFFE65100),
            ),
          ),
          const SizedBox(height: 18),
          _RecentJobItem(
            company: 'Lunar Djaja Corp.',
            title: 'Database Engineer',
            salary: '\$500 - \$1,000',
            location: 'London, United Kingdom',
            iconBgColor: const Color(0xFF5E35B1),
            onTap: () => onJobTap?.call(
              'Lunar Djaja Corp.',
              'Database Engineer',
              '\$500 - \$1,000',
              'London, United Kingdom',
              const Color(0xFF5E35B1),
            ),
          ),
          const SizedBox(height: 18),
          _RecentJobItem(
            company: 'Darkseer Studios',
            title: 'Senior Software Engineer',
            salary: '\$500 - \$1,000',
            location: 'Medan, Indonesia',
            iconBgColor: const Color(0xFF4A4A4A),
            onTap: () => onJobTap?.call(
              'Darkseer Studios',
              'Senior Software Engineer',
              '\$500 - \$1,000',
              'Medan, Indonesia',
              const Color(0xFF4A4A4A),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentJobItem extends StatelessWidget {
  final String company;
  final String title;
  final String salary;
  final String location;
  final Color iconBgColor;
  final VoidCallback? onTap;

  const _RecentJobItem({
    required this.company,
    required this.title,
    required this.salary,
    required this.location,
    required this.iconBgColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.album, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    company,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: AppColors.textGrey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: AppColors.textDark,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.monetization_on_outlined,
                        size: 18,
                        color: AppColors.primaryPurple,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        salary,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.work_outline,
                        size: 18,
                        color: AppColors.primaryPurple,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        location,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onAccountTap;

  const HomeBottomNavBar({
    super.key,
    this.currentIndex = 0,
    required this.onTap,
    this.onAccountTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<_NavItemData> items = const [
      _NavItemData(label: 'Home', icon: Icons.home_outlined),
      _NavItemData(label: 'Interviews', icon: Icons.description_outlined),
      _NavItemData(label: 'Account', icon: Icons.person_outline),
    ];

    return Container(
      height: 76,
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
              onTap: () {
                if (index == 2 && onAccountTap != null) {
                  onAccountTap!();
                } else {
                  onTap(index);
                }
              },
              child: SizedBox(
                height: 71,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(items[index].icon, size: 28, color: activeColor),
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
                        fontSize: 12,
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

class _NavItemData {
  final String label;
  final IconData icon;

  const _NavItemData({required this.label, required this.icon});
}
