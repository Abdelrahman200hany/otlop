import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class SeeMoreCustomWidget extends StatelessWidget {
  const SeeMoreCustomWidget({
    super.key,
    required this.moreSecText,
    this.onPressed,
  });
  final String moreSecText;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          moreSecText,
          style: AppStyle.styleBold16(context).copyWith(color: Colors.black),
        ),

        TextButton(
          onPressed: onPressed,
          child: Text(
            'عرض الكل ',
            style: AppStyle.styleSRegular13(
              context,
            ).copyWith(color: AppColor.ksecondaryColor),
          ),
        ),
      ],
    );
  }
}
