import 'package:flutter/material.dart';
import 'package:otlob/feature/cart/presentation/views/cart_view.dart';
import 'package:otlob/feature/catogry/presentation/views/catigry_view.dart';
import 'package:otlob/feature/home/presentation/views/home_view.dart';
import 'package:otlob/feature/main_view/presentaion/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:otlob/feature/profile/presentaion/views/profile_view.dart';

class MainViewBody extends StatefulWidget {
  const MainViewBody({super.key});

  @override
  State<MainViewBody> createState() => _MainViewBodyState();
}

class _MainViewBodyState extends State<MainViewBody> {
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
