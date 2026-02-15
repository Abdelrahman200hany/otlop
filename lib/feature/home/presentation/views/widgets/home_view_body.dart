import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/fake_custom_search_bar.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/search_view.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/banner_cursuse_slider_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/custom_home_app_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_popular_food_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/newest_food_item_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_all_product_item.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';
import 'package:otlob/feature/home/presentation/views/widgets/the_most_popular_item_list.dart';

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
            CustomHomeSliverAppBar(),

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
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 18),
                child: BannerCarsuselSliderLsit(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 10),
                child: SeeMoreCustomWidget(
                  moreSecText: 'عروض لفترة محدودة',

                  onPressed: () {
                    Navigator.pushNamed(context, SeeAllProduct.routeName);
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18),
                child: MostPopularResturantList(),
              ),
            ),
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
            MostPopularFoodList(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 10),
                child: SeeMoreCustomWidget(
                  moreSecText: 'مقترح لك ',

                  onPressed: () {
                    Navigator.pushNamed(context, SeeAllProduct.routeName);
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18),
                child: MostPopularResturantList(),
              ),
            ),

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
            NewestFoodItemList(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(bottom: 18),
                child: SeeMoreCustomWidget(
                  moreSecText: ' المضاف حديثًا  ',
                  onPressed: () {
                    Navigator.pushNamed(context, SeeAllProduct.routeName);
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(child: TheMostPopularItemPlate()),
          ],
        ),
      ),
    );
  }
}

class MostPopularResturantList extends StatelessWidget {
  const MostPopularResturantList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: 5,
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsetsGeometry.only(left: 8),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, ProductItemDetailsView.routeName);
            },
            child: MostPopularResturantsItmes(),
          ),
        ),
      ),
    );
  }
}
