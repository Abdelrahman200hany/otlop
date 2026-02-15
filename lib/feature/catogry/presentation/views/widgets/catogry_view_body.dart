import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/build_model_bottom_sheet.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/filter_catogry.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/catogry_item_filttering_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_all_product_list.dart';

class CatogryViewBody extends StatelessWidget {
  const CatogryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'المتجات', wantedNotacationBottomIcon: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18),

                child: CatogryItemFiltteringList(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 18, bottom: 24),

                child: FilerCatogry(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      builder: (context) => BuildModelBottomSheet(),
                    );
              
                  },
                ),
              ),
            ),

               SeeAllProductsList(), 
          ],
        ),
      ),
    );
  }
}
