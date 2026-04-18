import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/newest_product_items_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';

class NewestproductsItemSec extends StatelessWidget {
  const NewestproductsItemSec({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 18),
            child: SeeMoreCustomWidget(
              moreSecText: ' المضاف حديثًا  ',
              onPressed: () {
                Navigator.pushNamed(context, SeeAllProduct.routeName);
              },
            ),
          ),
          NewestProductItemsList(),
        ],
      ),
    );
  }
}
