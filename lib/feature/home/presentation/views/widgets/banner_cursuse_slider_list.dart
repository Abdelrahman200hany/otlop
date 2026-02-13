import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/widgets/banner_list.dart';
import 'package:otlob/feature/on_boarding/presentation/views/widgets/doits_list.dart';

class BannerCarsuselSliderLsit extends StatefulWidget {
  const BannerCarsuselSliderLsit({super.key});

  @override
  State<BannerCarsuselSliderLsit> createState() =>
      _BannerCarsuselSliderLsitState();
}

class _BannerCarsuselSliderLsitState extends State<BannerCarsuselSliderLsit> {
  final CarouselSliderController carouselSliderController =
      CarouselSliderController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        BannerCarsuselSlide(
          carouselSliderController: carouselSliderController,
          index: (int value) {
            currentIndex = value;
            setState(() {});
          },
        ),

        SizedBox(height: 10),
        DoitsList(isActive: currentIndex ,itemsListcounter: 3,),
      ],
    );
  }
}
