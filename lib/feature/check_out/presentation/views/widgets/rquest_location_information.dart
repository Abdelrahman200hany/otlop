import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/complete_order_request_item.dart';

class RequestlocationInforamtion extends StatelessWidget {
  const RequestlocationInforamtion({super.key});

  @override
  Widget build(BuildContext context) {
    return CompleteOrderRequestItem(
      title: 'عنوان الفرع ',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,

        children: [
          SizedBox(
            height: 24,
            width: 24,
            child: Center(
              child: SvgPicture.asset(
                Assets.imageLocation,
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
          SizedBox(width: 8),
          Text(
            '123 شارع النصر، مدينة نصر، القاهرة',
            style: AppStyle.styleSRegular13(context),
          ),
        ],
      ),
    );
  }
}
