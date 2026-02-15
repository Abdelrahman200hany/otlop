import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class ModelBottomSheetItem extends StatelessWidget {
  const ModelBottomSheetItem({
    super.key,
    this.isFiltterd = false,
    this.onTap,
    required this.text,
  });
  final bool isFiltterd;
  final void Function()? onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            height: 16,
            width: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isFiltterd ? AppColor.kPrimaryColordark : Colors.white,
              border: Border.all(color: Colors.black.withValues(alpha: 0.2)),
            ),
            duration: Duration(microseconds: 300),
          ),
          SizedBox(width: 12),
          Text(
            text,
            style: AppStyle.styleBold13(context).copyWith(color: Colors.black),
          ),
        ],
      ),
    );
  }
}
