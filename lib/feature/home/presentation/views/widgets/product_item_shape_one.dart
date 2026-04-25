import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/custom_descount_text.dart';
import 'package:otlob/feature/home/presentation/views/widgets/restorant_logo.dart';

class ProductItemShapeOneGrid extends StatelessWidget {
  const ProductItemShapeOneGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.grey.shade300, width: 1.0),

        // color: Colors.green,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 3 / 2,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(Assets.imagePazzi),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.0),
                      topRight: Radius.circular(8.0),
                    ),
                  ),
                ),
                Positioned(
                  top: 8.0,
                  right: 8.0,
                  child: CircleAvatar(
                    radius: 12.0,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.favorite_border,
                      size: 16.0,
                      color: Colors.red,
                    ),
                  ),
                ),
                Positioned(
                  top: -16,

                  // backgroundColor: Colors.white,
                  child: ResturantLogo(loge: Assets.imageResturant),
                ),
                Positioned(
                  top: 0,
                  left: 8,
                  child: Container(
                    decoration: BoxDecoration(color: AppColor.kPrimaryColor),

                    padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '30',
                          style: AppStyle.styleSRegular13(
                            context,
                          ).copyWith(color: Colors.white),
                        ),
                        Text(
                          '%',
                          style: AppStyle.styleSRegular13(
                            context,
                          ).copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 2, right: 4),
            child: Text(
              'بيتزا 88 ',
              style: AppStyle.styleBold16(
                context,
              ).copyWith(color: const Color(0xFF949D9E)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 2, right: 4),
            child: Text(
              'بيتزا مارجريتا و قليل من السلامي المدخن ',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyle.styleSRegular16(
                context,
              ).copyWith(color: Colors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: DescoundWidget(oldPrice: '200', productPrice: '300'),
          ),
        ],
      ),
    );
  }
}

class ProductItemShapeOneList extends StatelessWidget {
  const ProductItemShapeOneList({super.key, required this.productitem});
  final ProductEntitiy productitem;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 150 / 230,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.grey.shade300, width: 1.0),

          // color: Colors.green,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 3 / 2,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: productitem.foodImage != null
                            ? MemoryImage(
                                productitem.foodImage!,

                                // width: double.infinity,
                              )
                            : AssetImage(Assets.imagePasta),
                        fit: BoxFit.fill,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.0),
                        topRight: Radius.circular(8.0),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8.0,
                    right: 8.0,
                    child: CircleAvatar(
                      radius: 12.0,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.favorite_border,
                        size: 16.0,
                        color: Colors.red,
                      ),
                    ),
                  ),
                  Positioned(
                    top: -16,

                    // backgroundColor: Colors.white,
                    child: ResturantLogo(loge: Assets.imageResturant),
                  ),
                  Positioned(
                    top: 0,
                    left: 8,
                    child: Container(
                      decoration: BoxDecoration(color: AppColor.kPrimaryColor),

                      padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '30',
                            style: AppStyle.styleSRegular13(
                              context,
                            ).copyWith(color: Colors.white),
                          ),
                          Text(
                            '%',
                            style: AppStyle.styleSRegular13(
                              context,
                            ).copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 2, right: 4),
              child: Text(
                productitem.resturantName ?? 'علي',
                style: AppStyle.styleBold16(
                  context,
                ).copyWith(color: const Color(0xFF949D9E)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 2, right: 4),
              child: Text(
                productitem.foodTitle ??
                    'بيتزا مارجريتا و قليل من السلامي المدخن ',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppStyle.styleSRegular16(
                  context,
                ).copyWith(color: Colors.black),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: DescoundWidget(
                oldPrice: productitem.oldPrice.toString(),
                productPrice: productitem.foodprice.toString(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
