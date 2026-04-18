import 'package:flutter/material.dart';
import 'package:otlob/feature/cart/presentation/views/cart_view.dart';
import 'package:otlob/feature/catogry/presentation/views/catigry_view.dart';
import 'package:otlob/feature/home/presentation/views/home_view.dart';
import 'package:otlob/feature/main_view/presentaion/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:otlob/feature/profile/presentaion/views/profile_view.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});
  static const routeName = 'Homeview';

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int currentPageIndex = 0;
  List<Widget> widgets = [HomeView(), CatogryView(), CartView(), ProfileView()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavigationBar(
        onItemSelected: (onItemSelected) {
          currentPageIndex = onItemSelected;
          setState(() {});
        },
      ),
      body: IndexedStack(index: currentPageIndex, children: widgets),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
// import 'package:otlob/feature/home/presentation/views/home_view.dart';
// import 'package:otlob/feature/check_out/presentation/views/check_out_view.dart';
// import 'package:otlob/feature/home/presentation/views/widgets/custom_bottom_navigation_bar.dart';

// class MainView extends StatefulWidget {
//   const MainView({super.key});
//   static const routeName = 'Homeview';

//   @override
//   State<MainView> createState() => _MainViewState();
// }

// class _MainViewState extends State<MainView> {
//   final PersistentTabController _controller = PersistentTabController(
//     initialIndex: 0,
//   );

// @override
//   // void dispose() {
//   //   _controller.dispose();
//   //   super.dispose();
//   // }

//   final List<Widget> _screens = const [
//     HomeView(),
//     SizedBox(),
//     CheckOutView(),
//     SizedBox(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return PersistentTabView.custom(
//       context,
//       controller: _controller,
//       screens: _screens
//           .map((screen) => CustomNavBarScreen(screen: screen))
//           .toList(),
//       itemCount: _screens.length,
//       backgroundColor: Colors.white,
//       customWidget: CustomBottomNavigationBar(
//         selectedIndex: _controller.index,
//         onItemSelected: (currentPageIndex) =>
//             _controller.jumpToTab(currentPageIndex),
//       ),
//     );
//   }
// }
