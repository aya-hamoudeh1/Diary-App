import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/core/router/app_router.dart';
import 'package:flutter/material.dart';

import 'bottom_nav_bar_item.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 77,
      color: AppColors.secondarySoft,
      elevation: 4,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BottomNavBarItem(
            svgPath: 'assets/images/svg/home.svg',
            label: 'Home',
            isSelected: selectedIndex == 0,
            onTap: () => onItemTapped(0),
          ),
          BottomNavBarItem(
            svgPath: 'assets/images/svg/add.svg',
            label: 'Add',
            isSelected: false,
            onTap: () {
              Navigator.of(context).pushNamed(AppRoutes.createUpdateMemory);
            },
          ),
          BottomNavBarItem(
            svgPath: 'assets/images/svg/profile.svg',
            label: 'Profile',
            isSelected: selectedIndex == 1,
            onTap: () => onItemTapped(1),
          ),
        ],
      ),
    );
  }
}
