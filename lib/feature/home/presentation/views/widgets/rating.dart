import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class Rating extends StatelessWidget {
  const Rating({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '4.5',
          style: AppStyle.styleSRegular13(
            context,
          ).copyWith(color: AppColor.kRatingColor),
        ),
        SizedBox(width: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: SvgPicture.asset(Assets.imageStartRating),
        ),
      ],
    );
  }
}
