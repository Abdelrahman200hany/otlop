import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';
import 'package:otlob/feature/home/presentation/views/widgets/suggetion_product_list.dart';

class SuggetionProductSec extends StatelessWidget {
  const SuggetionProductSec({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10),
            child: SeeMoreCustomWidget(
              moreSecText: 'مقترح لك ',

              onPressed: () {
                Navigator.pushNamed(context, SeeAllProduct.routeName);
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 18),
            child: SuggestionProductList(productList: []),
          ),
        ],
      ),
    );
  }
}
