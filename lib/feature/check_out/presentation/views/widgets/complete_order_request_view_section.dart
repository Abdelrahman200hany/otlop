import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/request_total_price_inforamtion.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/rquest_location_information.dart';

class CompleteOrderRequestSection extends StatelessWidget {
  const CompleteOrderRequestSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: kVerticalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RequsetTotalPriceInforamtion(),
          SizedBox(height: 24),
          RequestlocationInforamtion(),
        ],
      ),
    );
  }
}
