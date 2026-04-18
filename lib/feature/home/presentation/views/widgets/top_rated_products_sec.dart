import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/top_rated_product_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';

class TopRatedProductsSec extends StatelessWidget {
  const TopRatedProductsSec({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(top: 10, bottom: 18),
            child: SeeMoreCustomWidget(
              moreSecText: 'الأكثر تقييمًا',

              onPressed: () {
                Navigator.pushNamed(context, SeeAllProduct.routeName);
              },
            ),
          ),
        ),
        TopRatedProductList(),
      ],
    );
  }
}
