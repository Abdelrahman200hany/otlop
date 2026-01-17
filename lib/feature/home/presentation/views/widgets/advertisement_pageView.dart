import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/widgets/class.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/doits_list.dart';

class AdvertisementPageView extends StatefulWidget {
  const AdvertisementPageView({super.key});

  @override
  State<AdvertisementPageView> createState() => _AdvertisementPageViewState();
}

class _AdvertisementPageViewState extends State<AdvertisementPageView> {
  late PageController controller;
  int currentpagePageIndex = 0;
  @override
  void initState() {
    super.initState();
    controller = PageController();
    controller.addListener(() {
      currentpagePageIndex = controller.page!.round();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AdvertisementExpandablePageView(controller: controller),
        SizedBox(height: 16),

        DoitsList(isActive: currentpagePageIndex),
      ],
    );
  }
}
