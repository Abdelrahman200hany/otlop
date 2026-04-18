import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class NoticeTag extends StatelessWidget {
  const NoticeTag({
    super.key,
    required this.icons,
    required this.title,
    required this.backGroundcolor,
    required this.titleColor,
    required this.iconColor,
  });
  final IconData icons;
  final Color backGroundcolor, titleColor, iconColor;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: backGroundcolor,
        border: Border.all(
          color: AppColor.kPrimaryColor.withValues(alpha: 0.9),
          width: 1,
        ),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Icon(icons, color: iconColor),
            ),
            SizedBox(width: 2),
            Text(
              title,
              style: AppStyle.styleSRegular13(
                context,
              ).copyWith(color: titleColor),
            ),
          ],
        ),
      ),
    );
  }
}
