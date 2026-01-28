
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/complete_order_request_item.dart';

class RequsetTotalPriceInforamtion extends StatelessWidget {
  const RequsetTotalPriceInforamtion({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CompleteOrderRequestItem(
      title: 'ملخص الطلب :',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
    
        children: [
          Row(
            children: [
              Text(
                'المجموع الفرعي :',
                style: AppStyle.styleSRegular13(context),
              ),
              Spacer(),
              Text('150 جنيه', style: AppStyle.styleSRegular13(context)),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text('خدمة : ', style: AppStyle.styleSRegular13(context)),
              Spacer(),
              Text('30 جنيه', style: AppStyle.styleSRegular13(context)),
            ],
          ),
          SizedBox(height: 10),
          Divider(thickness: 1, color: Colors.grey.shade300),
          SizedBox(height: 10),
    
          Row(
            children: [
              Text(
                'المجموع النهائي :',
                style: AppStyle.styleBold16(
                  context,
                ).copyWith(color: Colors.black),
              ),
              Spacer(),
              Text(
                '180 جنيه',
                style: AppStyle.styleBold16(
                  context,
                ).copyWith(color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
