import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/custom_on_Boarding_navagation.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/custom_page_view.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/doits_list.dart';

class OnBoradingViewBody extends StatefulWidget {
  const OnBoradingViewBody({super.key});

  @override
  State<OnBoradingViewBody> createState() => _OnBoradingViewBodyState();
}

class _OnBoradingViewBodyState extends State<OnBoradingViewBody> {
  @override
  void initState() {
    controller = PageController();
    controller.addListener(() {
      currentpage = controller.page!.round();
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  late PageController controller;
  int currentpage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: kHoriztailPadding),
        child: Column(
          children: [
            SizedBox(height: 50),
            CustomPAgeview(controller: controller),
            SizedBox(height: 16),
            DoitsList(isActive: currentpage ,itemsListcounter: 2,),
            Spacer(),

            NavigationOnBoadingBottom(
              currentpage: currentpage,
              controller: controller,
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
