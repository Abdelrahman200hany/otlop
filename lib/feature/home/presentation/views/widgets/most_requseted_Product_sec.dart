
import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_request_products_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';

class MostRequestProductItemSec extends StatelessWidget {
  const MostRequestProductItemSec({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(bottom: 18, top: 10),
            child: SeeMoreCustomWidget(
              moreSecText: 'الاكثر طالبا ',
              onPressed: () {
                Navigator.pushNamed(context, SeeAllProduct.routeName);
              },
            ),
          ),
        ),

        MostRequestProductItemslist(),
      ],
    );
  }
}
