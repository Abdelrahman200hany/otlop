
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/assets.dart';

class ResturantLogo extends StatelessWidget {
  const ResturantLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(Assets.imageResturant),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
