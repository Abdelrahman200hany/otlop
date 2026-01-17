import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_body_des.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_picture_des.dart';

class ProductItemDes extends StatelessWidget {
  const ProductItemDes({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ProductItemPicDes(),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: kHoriztailPadding,
            vertical: 20,
          ),
          child: ProductItemBodyDes(),
        ),
      ],
    );
  }
}