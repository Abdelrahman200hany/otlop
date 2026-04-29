
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/dummy_products.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/widgets/search_list.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SearchProdcutlistBlocBuilder extends StatelessWidget {
  const SearchProdcutlistBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductSuccess) {
          return SearchList(searchList: state.productlist);
        } else {
          return Skeletonizer(
            child: SearchList(searchList: DummyProduct.dummyProductList),
          );
        }
      },
    );
  }
}
