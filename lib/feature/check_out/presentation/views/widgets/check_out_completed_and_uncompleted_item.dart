import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class CheckOutcompletedItem extends StatelessWidget {
  const CheckOutcompletedItem({super.key, required this.stepName});

  final String stepName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 11.5,
          backgroundColor: AppColor.kPrimaryColordark,
          child: Center(
            child: Icon(Icons.check, color: Colors.white, size: 18),
          ),
        ),
        SizedBox(width: 6),
        Text(
          stepName,
          style: AppStyle.styleBold13(
            context,
          ).copyWith(color: const Color(0x7F1B5E37).withValues(alpha: 0.5)),
        ),
      ],
    );
  }
}

class CheckOutUncompletedItem extends StatelessWidget {
  const CheckOutUncompletedItem({
    super.key,
    required this.itemCounterStep,
    required this.stepName,
  });
  final int itemCounterStep;
  final String stepName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Container(
          width: 20,
          height: 20,
          decoration: ShapeDecoration(
            color: const Color(0xFFF2F3F3) /* 50 */,
            shape: OvalBorder(),
          ),
          child: Center(
            child: Text(
              '$itemCounterStep',
              style: AppStyle.styleSRegular13(
                context,
              ).copyWith(color: const Color(0xFF000000)),
            ),
          ),
        ),
        SizedBox(width: 6),
        Text(stepName, style: AppStyle.styleBold13(context)),
      ],
    );
  }
}
