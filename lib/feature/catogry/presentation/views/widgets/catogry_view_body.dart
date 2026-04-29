import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/build_model_bottom_sheet.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/catogry_list_bloc_builder.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/filter_catogry.dart';
import 'package:otlob/feature/catogry/presentation/views/widgets/catogry_item_filttering_list.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';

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
                     final cubit = context.read<ProductCubit>();
                    showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      builder: (_) => BlocProvider.value(
      value: cubit,
      child: BuildModelBottomSheet(),
    ),
                    );
                  },
                ),
              ),
            ),

            CatogryListBlocBuilder(),
          ],
        ),
      ),
    );
  }
}
