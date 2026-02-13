import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/cart/presentation/views/widgets/cart_view_body_details.dart';
import 'package:otlob/feature/check_out/presentation/views/check_out_view.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'السلة'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: Column(
          children: [
            CartViewBodyDetails(),
            CustomTextBottomWithBackground(
              text: 'ادفع 150',
              ontap: () {
                Navigator.pushNamed(context, CheckOutView.routeName);
              },
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
