import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/rating.dart';

class ProdcutItemShapeTwo extends StatelessWidget {
  const ProdcutItemShapeTwo({
    super.key,

    required this.containerHight,

    required this.itemProduct,
    this.containerWidth = double.infinity,
  });
  final double containerHight;
  final double containerWidth;
  final ProductEntitiy itemProduct;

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
                  image: itemProduct.foodImage != null
                      ? MemoryImage(
                          itemProduct.foodImage!,

                          // width: double.infinity,
                        )
                      : AssetImage(Assets.imagePasta),
                  fit: BoxFit.fill,
                ),
              ),
            ),

            Positioned(
              bottom: 10,
              left: 5,
              child: Text(
                '${itemProduct.foodprice ?? 120}',
                style: AppStyle.styleBold16(context),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          itemProduct.foodDescretion ?? 'بيتزا بالجبن ',
          style: AppStyle.styleSemiBold16(
            context,
          ).copyWith(color: Colors.black),
        ),
        SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('(7 تقيمات )', style: AppStyle.styleSRegular12(context)),
            SizedBox(width: 2),
            Text(
              itemProduct.resturantName ?? "عم سمير ",
              style: AppStyle.styleSRegular12(context),
            ),
            SizedBox(width: 4),
            Rating(rating: itemProduct.foodRating ?? 3),
          ],
        ),
      ],
    );
  }
}
