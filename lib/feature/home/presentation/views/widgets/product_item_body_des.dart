import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_extra_data_des.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_header_des.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_review_des.dart';

class ProductItemBodyDes extends StatelessWidget {
  const ProductItemBodyDes({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProductItemHeaderDes(),
        SizedBox(height: 16),
        ProductItemReviewDes(),
        SizedBox(height: 16),
        Text(
          'تشمل الوجبه صدر من الدجاج الطازج و الارز مع اضافه السطلطات الجانبيه مع العيش ',
          style: AppStyle.styleSemiBold13(
            context,
          ).copyWith(color: const Color(0xff979899)),
        ),

        SizedBox(height: 16),
        ProductItemBodyExtraDataDes(
          title: 'وقت الاستلام',
          subTitle: 'من الساعه 8 صابحا ال 12 ظهرا',
          icon: Icons.alarm,

          wantedArrow: false,
        ),
        ProductItemBodyExtraDataDes(
          title: 'الموقع',
          subTitle: 'الدقي بجوار بنك  فيصل',
          icon: Icons.location_on_outlined,
        ),
        ProductItemBodyExtraDataDes(
          title: 'التواصل',
          subTitle: '01124621027',
          icon: Icons.call,
        ),
      ],
    );
  }
}
