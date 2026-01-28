
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/payment_visa_option.dart';

class PaymentVisaOptionsList extends StatelessWidget {
  const PaymentVisaOptionsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        PaymentVisaOptions(
          image: Assets.imageVisa,
          backGroundColor: const Color(0xFF1434CB),
        ),
    
        SizedBox(width: 8),
        PaymentVisaOptions(
          backGroundColor: Colors.white,
          image: Assets.imageMastercard,
        ),
      ],
    );
  }
}
