import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/helpers/build_snack_bar.dart';
import 'package:otlob/core/helpers/dummy_products.dart';
import 'package:otlob/feature/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/home/presentation/views/widgets/offor_products_list.dart';
import 'package:otlob/feature/home/presentation/views/widgets/see_more_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OfferProductSecBlocBuilder extends StatelessWidget {
  const OfferProductSecBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductCubit, ProductState>(
      listener: (context, state) {
        if (state is ProductFaulire) {
          buildErrorSnackBar(message: state.errorMessage, context: context);
        }
        // if (state is ProductSuccess) {
        //   buildErrorSnackBar(
        //     message: ' ${state.productlist.length}',
        //     context: context,
        //   );
        // }
      },
      builder: (context, state) {
        if (state is ProductSuccess) {
          return SliverToBoxAdapter(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: SeeMoreCustomWidget(
                    moreSecText: 'عروض لفترة محدودة',

                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        SeeAllProduct.routeName,
                        arguments: state.productlist,
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 18),
                  child: OfforProdcutslist(productList: state.productlist),
                ),
              ],
            ),
          );
        } else if (state is ProductFaulire) {
          return SliverToBoxAdapter(child: Text(state.errorMessage));
        } else {
          return Skeletonizer.sliver(
            child: SliverToBoxAdapter(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: SeeMoreCustomWidget(
                      moreSecText: 'عروض لفترة محدودة',

                      onPressed: () {
                        Navigator.pushNamed(context, SeeAllProduct.routeName);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 18),
                    child: OfforProdcutslist(
                      productList: DummyProduct.dummyProductList,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
