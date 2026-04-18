import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/widgets/advertisement_Item.dart';

class AdvertisementExpandablePageView extends StatelessWidget {
  const AdvertisementExpandablePageView({super.key, required this.controller});
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return ExpandablePageView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 2,
      controller: controller,

      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 8),
          child: AdvertisementItem(),
        );
      },
    );
  }
}
