import 'package:flutter/material.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_all_product_item.dart';

class SeeAllProductView extends StatelessWidget {
  const SeeAllProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'اشهر الماكلوات', wantedIconBack: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
            childAspectRatio: 150/210,
          ),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, ProductItemDetailsView.routeName);
            },
            child: SeeAllProductItem(),
          ),
          itemCount: 10,
        ),
      ),
    );
  }
}
