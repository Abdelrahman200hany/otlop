import 'package:flutter/material.dart';
import 'package:otlob/feature/main_view/domain/entity/bottom_navigation_bar_item_entity.dart';

import 'package:otlob/feature/main_view/presentaion/views/widgets/active_and_inactive_navagation_bar_item.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({
    super.key,
    required this.isActive,
    required this.item,
  });
  final bool isActive;
  final BottomNavigationBarItemEntity item;

  @override
  Widget build(BuildContext context) {
    return isActive
        ? ActiveNavigationBarItem(activeIcon: item.activeIcon, name: item.name)
        : InActiveNavigationBarItem(inActiveIcon: item.inActiveIcon);
  }
}
