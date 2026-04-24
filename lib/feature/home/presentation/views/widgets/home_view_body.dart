import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/fake_custom_search_bar.dart';
import 'package:otlob/feature/home/presentation/views/search_view.dart';
import 'package:otlob/feature/home/presentation/views/widgets/banner_cursuse_slider_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/custom_home_app_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_requseted_Product_sec.dart';
import 'package:otlob/feature/home/presentation/views/widgets/newest_product_items_sec.dart';
import 'package:otlob/feature/home/presentation/views/widgets/offer_products_sec.dart';
import 'package:otlob/feature/home/presentation/views/widgets/suggetion_products_sec.dart';
import 'package:otlob/feature/home/presentation/views/widgets/top_rated_products_sec.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            // custom Home App Bar
            CustomHomeSliverAppBar(),
            // fake Search bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 18),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, SearchView.routeName);
                  },

                  child: FakeCustomSearchBar(),
                ),
              ),
            ),
            // Banner List
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 18),
                child: BannerCarsuselSliderLsit(),
              ),
            ),
            OfferProductSec(),
            // TopRatedProductsSec(),
            // SuggetionProductSec(),
            // MostRequestProductItemSec(),
            // NewestproductsItemSec(),
          ],
        ),
      ),
    );
  }
}
