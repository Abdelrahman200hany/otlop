import 'package:flutter/material.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/complete_order_request_view_section.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/shipping_view_section.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/payment_section_view.dart';

class CheckOutPageViewS extends StatelessWidget {
  const CheckOutPageViewS({super.key, required this.controller});
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: getPages().length,
      itemBuilder: (context, index) {
        return getPages()[index];
      },
    );
  }

  List<Widget> getPages() {
    return [
      CheckOutShippingViewSection(),
      PaymentSectionView(),
      CompleteOrderRequestSection(),
    ];
  }
}
