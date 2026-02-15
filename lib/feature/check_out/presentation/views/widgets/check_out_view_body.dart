import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/check_out_step_list.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/check_out_page_views.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/complete_order_seccess_view.dart';

class CheckOutViewBody extends StatefulWidget {
  const CheckOutViewBody({super.key});

  @override
  State<CheckOutViewBody> createState() => _CheckOutViewBodyState();
}

class _CheckOutViewBodyState extends State<CheckOutViewBody> {
  late PageController controller;
  int currentPage = 0;
  @override
  void initState() {
    controller = PageController();
    controller.addListener(() {
      currentPage = controller.page!.round();
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'التجهيبز', wantedIconBack: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: Column(
          children: [
            SizedBox(height: 30),
            CheckOutStepList(
              currentPageCounter: currentPage,
              controller: controller,
            ),
            Expanded(child: CheckOutPageViewS(controller: controller)),
            CustomTextBottomWithBackground(
              text: 'التالي',
              ontap: () {
                // controller.nextPage(
                //   duration: Duration(milliseconds: 300),
                //   curve: Curves.easeIn,
                // );

                if (currentPage == 2) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    CheckOutOrderSeccessView.routeName,
                    (route) => false,
                  );
                }
                controller.animateToPage(
                  currentPage + 1,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.fastOutSlowIn,
                );
              },
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
