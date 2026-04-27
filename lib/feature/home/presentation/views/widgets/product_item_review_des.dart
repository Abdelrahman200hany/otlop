import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/home/presentation/views/widgets/rating.dart';

class ProductItemReviewDes extends StatelessWidget {
  const ProductItemReviewDes({super.key, required this.rating});
  final num rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Rating(rating: rating),
        SizedBox(width: 10),
        Text(
          '(+ 20)',
          style: AppStyle.styleSemiBold13(
            context,
          ).copyWith(color: const Color(0xff979899)),
        ),
        SizedBox(width: 5),
        TextButton(
          onPressed: () {},
          child: Text(
            'مراجعه ',

            style: AppStyle.styleSemiBold16(
              context,
            ).copyWith(color: AppColor.ksecondaryColor),
          ),
        ),
      ],
    );
  }
}
