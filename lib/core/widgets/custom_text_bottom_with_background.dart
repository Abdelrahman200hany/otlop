import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class CustomTextBottomWithBackground extends StatelessWidget {
  const CustomTextBottomWithBackground({
    super.key,
    this.ontap,
    required this.text,
    this.isLoading = false,
  });
  final void Function()? ontap;
  final String text;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: TextButton(
        onPressed: ontap,
        style: TextButton.styleFrom(
          backgroundColor: AppColor.kPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
        ),
        child: Center(
          child: isLoading
              ? CircularProgressIndicator(color: Colors.white)
              : Text(text, style: AppStyle.styleBold16(context)),
        ),
      ),
    );
  }
}
