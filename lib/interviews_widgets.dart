import 'package:flutter/material.dart';
import 'package:software/home_widget.dart';

class InterviewItemModel {
  final String role;
  final String company;
  final String statusLabel;
  final bool isNewStatus;
  final String dateTime;
  final String callType;
  final bool isPrimaryAction;

  const InterviewItemModel({
    required this.role,
    required this.company,
    required this.statusLabel,
    required this.isNewStatus,
    required this.dateTime,
    required this.callType,
    required this.isPrimaryAction,
  });
}

// 1. الهيدر العلوي (Good Morning + My Interviews + You have 1 new invitation)
class InterviewsTopHeader extends StatelessWidget {
  final int invitationsCount;

  const InterviewsTopHeader({super.key, this.invitationsCount = 1});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 24, left: 24, right: 24, bottom: 44),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryPurple, AppColors.secondaryPurple],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Good Morning',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 13,
              color: Color(0xFFDAD2F5),
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'My Interviews',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 22,
              color: Color(0xFFFFFFFF),
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'You have $invitationsCount new invitation',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 13,
              color: Color(0xFFE6DFFF),
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

// 2. أزرار التبديل بين Upcoming و Past (مرنة داخل Row بدون overflow)
class InterviewsFilterTabs extends StatelessWidget {
  final bool isUpcomingSelected;
  final ValueChanged<bool> onTabChanged;

  const InterviewsFilterTabs({
    super.key,
    required this.isUpcomingSelected,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 40,
            child: ElevatedButton(
              onPressed: () => onTabChanged(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: isUpcomingSelected
                    ? AppColors.primaryPurple
                    : const Color(0xFFF3EFFC),
                foregroundColor: isUpcomingSelected
                    ? const Color(0xFFFFFFFF)
                    : const Color(0xFF5F5A85),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Text(
                'Upcoming',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: isUpcomingSelected
                      ? FontWeight.w600
                      : FontWeight.w400,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SizedBox(
            height: 40,
            child: TextButton(
              onPressed: () => onTabChanged(false),
              style: TextButton.styleFrom(
                backgroundColor: !isUpcomingSelected
                    ? AppColors.primaryPurple
                    : Colors.transparent,
                foregroundColor: !isUpcomingSelected
                    ? const Color(0xFFFFFFFF)
                    : const Color(0xFF5F5A85),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Text(
                'Past',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: !isUpcomingSelected
                      ? FontWeight.w600
                      : FontWeight.w400,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// 3. بطاقة المقابلة (Padding 16، Radius 16، زر VIEW DETAILS بعرض كامل متناسق)
class InterviewScheduleCard extends StatelessWidget {
  final InterviewItemModel item;
  final VoidCallback onViewDetails;

  const InterviewScheduleCard({
    super.key,
    required this.item,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: item.isPrimaryAction
              ? const Color(0xFFDAD0F5)
              : const Color(0xFFEDE9F7),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF283593),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.donut_large,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.role,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Color(0xFF212121),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.company,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 11,
                        color: AppColors.textGrey,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: item.isNewStatus
                      ? const Color(0xFF2E236C)
                      : const Color(0xFFEDE9F7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.statusLabel,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                    color: item.isNewStatus
                        ? Colors.white
                        : AppColors.primaryPurple,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 13,
                    color: AppColors.textGrey,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    item.dateTime,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 11,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.videocam_outlined,
                    size: 15,
                    color: AppColors.textGrey,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item.callType,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 11,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: item.isPrimaryAction
                ? ElevatedButton(
                    onPressed: onViewDetails,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      foregroundColor: const Color(0xFFFFFFFF),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'VIEW DETAILS',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        letterSpacing: 0.96,
                      ),
                    ),
                  )
                : ElevatedButton(
                    onPressed: onViewDetails,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF3EFFC),
                      foregroundColor: AppColors.primaryPurple,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'VIEW DETAILS',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        letterSpacing: 0.96,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// 4. شريط التنقل السفلي الخاص بالانترفيو (Home / Interview / Account)
class InterviewsBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final int badgeCount;
  final ValueChanged<int> onTap;

  const InterviewsBottomNavBar({
    super.key,
    this.currentIndex = 1,
    this.badgeCount = 1,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<_InterviewNavItem> items = const [
      _InterviewNavItem(label: 'Home', icon: Icons.home_outlined),
      _InterviewNavItem(label: 'Interview', icon: Icons.assignment_outlined),
      _InterviewNavItem(label: 'Account', icon: Icons.person_outline),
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
              : const Color(0xFF8E8E93);

          return Expanded(
            child: InkWell(
              onTap: () => onTap(index),
              child: SizedBox(
                height: 71,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(items[index].icon, size: 24, color: activeColor),
                        if (index == 1 && badgeCount > 0)
                          Positioned(
                            top: -4,
                            right: -7,
                            child: Container(
                              width: 15,
                              height: 15,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryPurple,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '$badgeCount',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 9,
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      items[index].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: isSelected
                            ? FontWeight.w600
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

class _InterviewNavItem {
  final String label;
  final IconData icon;

  const _InterviewNavItem({required this.label, required this.icon});
}
