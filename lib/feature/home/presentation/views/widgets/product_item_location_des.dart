import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class ProductItemLocationDes extends StatelessWidget {
  const ProductItemLocationDes({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: 'الاستلام في فرع المعادي فقط ',
        style: AppStyle.styleSemiBold16(context).copyWith(color: Colors.black),
        children: [
          TextSpan(
            text: '   الموقع ',
            style: AppStyle.styleBold13(
              context,
            ).copyWith(color: AppColor.ksecondaryColor),
            recognizer: TapGestureRecognizer()..onTap = () {},
          ),
        ],
      ),
    );
  }
}
