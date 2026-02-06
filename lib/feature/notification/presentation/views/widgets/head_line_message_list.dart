import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/custom_text_bottom.dart';

class HeadLineMessageList extends StatelessWidget {
  const HeadLineMessageList({
    super.key,
    this.onPressed,
    required this.headLineText,
  });

  final String headLineText;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Text(
              headLineText,
              style: AppStyle.styleBold16(
                context,
              ).copyWith(color: Colors.black),
            ),
            Spacer(),
            CustomTextBottom(
              onPressed: onPressed,
              text: 'تحديد الكل مقروء',
              textColor: const Color(0xFF949D9E),
            ),
            SizedBox(width: 5),
          ],
        ),
      ),
    );
  }
}
