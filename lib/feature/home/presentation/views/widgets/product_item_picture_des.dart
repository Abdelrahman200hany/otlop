import 'package:flutter/material.dart';
import 'package:otlob/core/utils/assets.dart';

class ProductItemPicDes extends StatelessWidget {
  const ProductItemPicDes({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.4,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imageDetailsItem),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}