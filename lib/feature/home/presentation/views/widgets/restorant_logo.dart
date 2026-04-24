import 'package:flutter/material.dart';

class ResturantLogo extends StatelessWidget {
  const ResturantLogo({super.key, required this.loge});
  final String loge;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(image: AssetImage(loge), fit: BoxFit.fill),
      ),
    );
  }
}
