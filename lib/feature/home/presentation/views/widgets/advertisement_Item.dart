import 'package:flutter/material.dart';
import 'package:otlob/core/utils/assets.dart';

class AdvertisementItem extends StatelessWidget {
  const AdvertisementItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(Assets.imageAdvertisementItem),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
