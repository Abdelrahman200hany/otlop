import 'package:otlob/core/utils/assets.dart';

class BottomNavigationBarItemEntity {
  final String activeIcon, inActiveIcon;
  final String name;

  BottomNavigationBarItemEntity({
    required this.inActiveIcon,
    required this.activeIcon,
    required this.name,
  });

  static List<BottomNavigationBarItemEntity> get bottomNavigationBarItems => [
    BottomNavigationBarItemEntity(
      activeIcon: Assets.imageBoldHome,
      inActiveIcon: Assets.imageOutlineHome,
      name: 'الرئيسية',
    ),
    BottomNavigationBarItemEntity(
      activeIcon: Assets.imageBoldCatogy,
      inActiveIcon: Assets.imageOutlineCatogy,
      name: 'المنتجات',
    ),
    BottomNavigationBarItemEntity(
      activeIcon: Assets.imageBoldShoppingCart,
      inActiveIcon: Assets.imageOutlineShoppingCart,
      name: 'سلة التسوق',
    ),

    BottomNavigationBarItemEntity(
      activeIcon: Assets.imageBoldUser,
      inActiveIcon: Assets.imageOutlineUser,
      name: 'حسابي',
    ),
  ];
}
