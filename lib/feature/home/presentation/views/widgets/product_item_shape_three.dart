import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/rating.dart';

class ProdcutItemShapethree extends StatelessWidget {
  const ProdcutItemShapethree({super.key, required this.itemProduct});
  final ProductEntitiy itemProduct;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 3.5 / 2.7,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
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
          ),
          SizedBox(width: 30),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemProduct.foodDescretion ?? 'بيتزا التوت من جوش',
                  style: AppStyle.styleSemiBold18(context),
                ),
                SizedBox(height: 4),
                Text(
                  itemProduct.resturantName ?? 'عم سمير',
                  style: AppStyle.styleSRegular12(context),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '(9 تقيمات )',
                      style: AppStyle.styleSRegular12(context),
                    ),
                    SizedBox(width: 10),
                    Rating(rating: itemProduct.foodRating ?? 4),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
