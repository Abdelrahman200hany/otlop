import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/check_out/presentation/views/check_out_view.dart';
// import 'package:otlob/feature/home/presentation/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_des.dart';

class ProductItemDetailsViewBody extends StatelessWidget {
  const ProductItemDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: CustomBottomNavigationBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: SingleChildScrollView(child: ProductItemDes())),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
              child: CustomTextBottomWithBackground(text: 'اضافه الي السله' , ontap: () {
                Navigator.pushNamed(context, CheckOutView.routeName);
              }),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}









