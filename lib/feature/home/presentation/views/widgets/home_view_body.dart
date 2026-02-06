import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/fake_custom_search_bar.dart';
import 'package:otlob/feature/catogry/presentation/views/catigry_view.dart';
import 'package:otlob/feature/home/presentation/views/search_view.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/advertisement_pageView.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_type-list.dart';
// import 'package:otlob/feature/home/presentation/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/custom_home_app_bar.dart';
import 'package:otlob/feature/home/presentation/views/widgets/most_popular_food_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/newest_food_item_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';
import 'package:otlob/feature/home/presentation/views/widgets/the_most_popular_item_list.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: CustomBottomNavigationBar(
      //   onItemSelected: (index) {},
      // ),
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
                child: AdvertisementPageView(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 10),
                child: SeeMoreCustomWidget(
                  moreSecText: 'التصنيفات',
                  onPressed: () {
                    Navigator.pushNamed(context, CatogryView.routeName);
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18),
                child: ProductItemTypeList(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 10, bottom: 18),
                child: SeeMoreCustomWidget(
                  moreSecText: 'أشهر الماكولات',
                  onPressed: () {
                    Navigator.pushNamed(context, SeeAllProduct.routeName);
                  },
                ),
              ),
            ),
            MostPopularFoodList(),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(bottom: 18),
                child: SeeMoreCustomWidget(moreSecText: 'الاكثر شهرة'),
              ),
            ),
            SliverToBoxAdapter(child: TheMostPopularItemPlate()),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(bottom: 18, top: 10),
                child: SeeMoreCustomWidget(moreSecText: 'أحدث الأصناف'),
              ),
            ),
            NewestFoodItemList(),
          ],
        ),
      ),
    );
  }
}
