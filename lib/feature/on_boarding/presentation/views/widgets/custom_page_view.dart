import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/on_boarding/data/models/onboadring_text_item_model.dart';

class CustomPageView extends StatefulWidget {
  const CustomPageView({super.key, required this.controller});
  final PageController controller;

  @override
  State<CustomPageView> createState() => _CustomPageViewState();
}

class _CustomPageViewState extends State<CustomPageView> {
  final List<OnboadringTextItemModel> items = const [
    OnboadringTextItemModel(
      title: 'ابحث عن الطعام الذي تحبه',
      subtitle: 'اكتشف أفضل الأطعمة من أكثر من 1,000 مطعم !',
    ),
    OnboadringTextItemModel(
      title: 'الاستلام من الفرع فقط ',
      subtitle: 'استلم طعامك من اقرب فرع على التطبيق بمجرد تقديم الطلب',
    ),
  ];
  int currentpage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: PageView(
            onPageChanged: (value) {
              currentpage = value;
              setState(() {});
            },
            controller: widget.controller,
            scrollDirection: Axis.horizontal,
            children: [
              Image.asset(Assets.imageOnBoarding1, fit: BoxFit.scaleDown),
              Image.asset(Assets.imageOnBoarding2, fit: BoxFit.scaleDown),
            ],
          ),
        ),
        SizedBox(height: 24),
        Text(items[currentpage].title, style: AppStyle.styleBold23(context)),
        SizedBox(height: 16),
        Text(
          items[currentpage].subtitle,
          style: AppStyle.styleBold16(
            context,
          ).copyWith(color: const Color(0xff7C7D7E)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
