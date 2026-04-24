import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_decoration.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/presentation/views/widgets/restorant_logo.dart';

class NotificationMessage extends StatelessWidget {
  const NotificationMessage({
    super.key,
    required this.isReaded,
    required this.decount,
  });

  final bool isReaded;
  final int decount;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      padding: const EdgeInsets.all(10),
      duration: Duration(milliseconds: 100),

      decoration: isReaded
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            )
          : AppDecoration.greyBoxContainer,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResturantLogo(loge: Assets.imageResturant),
          SizedBox(width: 5),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'خصم ',
                    style: AppStyle.styleSemiBold13(
                      context,
                    ).copyWith(color: Colors.black),
                  ),
                  TextSpan(
                    text: '$decount%',
                    style: AppStyle.styleSemiBold13(
                      context,
                    ).copyWith(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        '  ولا تنسي العروض الحصريه علي اسعار الفواكه بمناسبه العيد',
                    style: AppStyle.styleSemiBold13(
                      context,
                    ).copyWith(color: Colors.black),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(width: 5),
          Text('9 صباحا', style: AppStyle.styleSRegular13(context)),
        ],
      ),
    );
  }
}
