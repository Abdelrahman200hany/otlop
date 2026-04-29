
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/dummy_products.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_all_product_list.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CatogryListBlocBuilder extends StatelessWidget {
  const CatogryListBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductSuccess) {
          return SeeAllProductsList(productList: state.productlist);
        } else {
          return Skeletonizer.sliver(
            enabled: true,
            child: SeeAllProductsList(
              productList: DummyProduct.dummyProductList,
            ),
          );
        }
      },
    );
  }
}
