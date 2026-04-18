import 'package:flutter/material.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/offor_products_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';

class OfferProductSecBlocBuilder extends StatelessWidget {
  const OfferProductSecBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10),
            child: SeeMoreCustomWidget(
              moreSecText: 'عروض لفترة محدودة',

              onPressed: () {
                Navigator.pushNamed(context, SeeAllProduct.routeName);
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 18),
            child: OfforProdcutslist(),
          ),
        ],
      ),
    );
  }
}
