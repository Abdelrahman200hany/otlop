import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_search_bar.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/widgets/search_product_list_bloc_builder.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'ابحث عن ما تريده',
        wantedIconBack: true,
        wantedNotacationBottomIcon: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: Column(
          children: [
            SizedBox(height: 18),
            CustomSearchBar(
              onChanged: (value) {
                context.read<ProductCubit>().searchProducts(value);
              },
            ),
            SizedBox(height: 18),
            Expanded(child: SearchProdcutlistBlocBuilder()),

            SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}
