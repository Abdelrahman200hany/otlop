
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';

class DescoundWidget extends StatelessWidget {
  const DescoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '200',

          style: AppStyle.styleBold16(context).copyWith(color: Colors.black),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 20, right: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                '200',
                style: AppStyle.styleSRegular13(
                  context,
                ).copyWith(decoration: TextDecoration.lineThrough),
              ),
              SizedBox(width: 4),
              Text('جنيه', style: AppStyle.styleSRegular13(context)),
            ],
          ),
        ),
      ],
    );
  }
}
