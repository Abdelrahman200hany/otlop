
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class ProductItemType extends StatelessWidget {
  const ProductItemType({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage(Assets.imagePasta),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text('الدجاج المشوي',style: AppStyle.styleSemiBold13(context),)),
        ],
      ),
    );
  }
}
