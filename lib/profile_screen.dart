import 'package:flutter/material.dart';
import 'package:software/profileview_widget.dart';

class ProfileScreen extends StatelessWidget {
  final ValueChanged<int>? onNavTap;

  const ProfileScreen({super.key, this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return ProfileViewWidget(
      showBottomBar: true,
      currentNavIndex: 3,
      onNavTap: (index) {
        if (onNavTap != null) {
          onNavTap!(index);
        } else if (index == 0) {
          Navigator.pop(context);
        }
      },
    );
  }
}
