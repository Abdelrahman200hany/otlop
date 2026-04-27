import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/presentation/views/widgets/restorant_logo.dart';

class ProductItemHeaderDes extends StatelessWidget {
  const ProductItemHeaderDes({
    super.key,
    required this.resturantName,
    required this.resturantPrice,
  });
  final String resturantName;
  final num resturantPrice;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ResturantLogo(loge: Assets.imageResturant),
            title: Text('وسطة دجاج', style: AppStyle.styleBold19(context)),
            subtitle: Row(
              mainAxisSize: MainAxisSize.min,

              children: [
                Text(
                  resturantName,
                  style: AppStyle.styleSemiBold13(
                    context,
                  ).copyWith(color: AppColor.ksecondaryColor),
                ),
                SizedBox(width: 5),

                Text(
                  '/',
                  style: AppStyle.styleSemiBold13(
                    context,
                  ).copyWith(color: AppColor.ksecondaryColor),
                ),
                SizedBox(width: 5),
                Text(
                  '${resturantPrice.toInt()} جنيه',
                  style: AppStyle.styleSemiBold13(
                    context,
                  ).copyWith(color: AppColor.ksecondaryColor),
                ),
              ],
            ),
          ),
        ),
        // IncrementAndDecrementProductitem(),
      ],
    );
  }
}
