
import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_item.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_total_price_payment.dart';

class CartViewBodyDetails extends StatelessWidget {
  const CartViewBodyDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 24),
    
            Container(
              height: 36,
              decoration: BoxDecoration(color: const Color(0xFFEBF9F1)),
              child: Center(
                child: Text(
                  'لديك 3 منتجات في سله التسوق',
                  style: AppStyle.styleSRegular13(context).copyWith(
                    color: const Color(0xFF1B5E37) /* Green1-500 */,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
            CartItem(),
            CartItem(),
            SizedBox(height: 24),
            CartTotalPricePayment(),
          ],
        ),
      ),
    );
  }
}
