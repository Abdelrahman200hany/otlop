import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_decoration.dart';
import 'package:otlob/core/utils/app_style.dart';

class CompleteOrderRequestItem extends StatelessWidget {
  const CompleteOrderRequestItem({
    super.key,
    required this.title,
    required this.child,
  });
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppStyle.styleBold13(context).copyWith(color: Colors.black),
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(12),
          decoration: AppDecoration.greyBoxContainer,
          child: child,
        ),
      ],
    );
  }
}
