
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';

class DoitsItem extends StatelessWidget {
  const DoitsItem({super.key, required this.isActive});
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: 8,
      width: 8,
      duration: Duration(microseconds: 40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: isActive ? AppColor.kPrimaryColordark : Colors.grey,
      ),
    );
  }
}
