import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/filter_catogry.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_type-list.dart';

class CatogryViewBody extends StatelessWidget {
  const CatogryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        title: 'المتجات',
        wantedNotacationBottomIcon: true,
        wantedIconBack: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: CustomScrollView(
          slivers: [
             SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18,),
                child: FilerCatogry(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18, bottom: 18),
                child: ProductItemTypeList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

