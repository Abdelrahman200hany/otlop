import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

void buildErrorSnackBar({
  required String message,
  required BuildContext context,
}) {
  ScaffoldMessenger.of(context)
    ..removeCurrentSnackBar()
    ..showSnackBar(
      
      SnackBar(
                duration: Duration(seconds: 1,milliseconds: 600),

        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        behavior: SnackBarBehavior.floating,
        content: Text(
          message,
          style: AppStyle.styleSRegular16(
            context,
          ).copyWith(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ),
    );
}

void buildSuccessSnackBar({
  required String message,
  required BuildContext context,
}) {
  ScaffoldMessenger.of(context)
    ..removeCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: Duration(seconds: 1,milliseconds: 600),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        behavior: SnackBarBehavior.floating,
        content: Text(
          message,
          style: AppStyle.styleSRegular16(
            context,
          ).copyWith(color: Colors.white),
        ),
        backgroundColor: AppColor.kPrimaryColor,
      ),
    );
}
