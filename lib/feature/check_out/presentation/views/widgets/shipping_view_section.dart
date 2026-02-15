import 'package:flutter/material.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/shipping_view_item.dart';

class CheckOutShippingViewSection extends StatefulWidget {
  const CheckOutShippingViewSection({super.key});

  @override
  State<CheckOutShippingViewSection> createState() =>
      _CheckOutShippingViewSectionState();
}

class _CheckOutShippingViewSectionState
    extends State<CheckOutShippingViewSection> {
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          ShippingViewItem(
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
            },
            isSelected: selectedIndex == 0,
            title: 'الدفع عند الاستلام',
            subtile: 'التسليم من مكان الفرع ',
            price: '40 ',
          ),
          SizedBox(height: 16),
          ShippingViewItem(
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
            },
            isSelected: selectedIndex == 1,
            title: 'الدفع الان',
            subtile: 'التسليم من مكان الفرع ',
            price: '40',
          ),
        ],
      ),
    );
  }
}
