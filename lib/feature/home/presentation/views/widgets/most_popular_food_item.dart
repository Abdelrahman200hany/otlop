import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/presentation/views/widgets/rating.dart';

class MostPopularFoodItem extends StatelessWidget {
  const MostPopularFoodItem({
    super.key,
    required this.containerHight,
    this.containerWidth = double.infinity,
  });
  final double containerHight;
  final double containerWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              width: containerWidth,
              height: containerHight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(Assets.imagePazzi),
                  fit: BoxFit.fill,
                ),
              ),
            ),

            Positioned(
              bottom: 10,
              left: 5,
              child: Text('150', style: AppStyle.styleBold16(context)),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          'بيتزا بالجبن ',
          style: AppStyle.styleSemiBold16(
            context,
          ).copyWith(color: Colors.black),
        ),
        SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('(124 تقيمات )', style: AppStyle.styleSRegular12(context)),
            SizedBox(width: 2),
            Text('روما بيتزا ', style: AppStyle.styleSRegular12(context)),
            SizedBox(width: 4),
            Rating(),
          ],
        ),
      ],
    );
  }
}
