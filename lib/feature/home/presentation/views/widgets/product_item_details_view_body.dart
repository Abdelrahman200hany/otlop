import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
// import 'package:otlob/feature/home/presentation/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_des.dart';

class ProductItemDetailsViewBody extends StatelessWidget {
  const ProductItemDetailsViewBody({super.key, required this.productitem});
  final ProductEntitiy productitem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: CustomBottomNavigationBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: ProductItemDes(productitem: productitem),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHoriztailPadding,
              ),
              child: CustomTextBottomWithBackground(
                text: 'اضافه الي السله',
                ontap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: AppColor.kPrimaryColor,
                      content: Text(
                        'تم تنفيذ العملية بنجاح ',
                        style: AppStyle.styleSRegular13(
                          context,
                        ).copyWith(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
