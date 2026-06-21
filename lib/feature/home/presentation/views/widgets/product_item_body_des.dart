import 'package:flutter/material.dart';
import 'package:otlob/core/helpers/url_lancher.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_extra_data_des.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_header_des.dart';
import 'package:otlob/feature/home/presentation/views/widgets/product_item_review_des.dart';

class ProductItemBodyDes extends StatelessWidget {
  const ProductItemBodyDes({super.key, required this.productitem});
  final ProductEntitiy productitem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProductItemHeaderDes(
          resturantName: productitem.resturantName ?? 'عم سمير',
          resturantPrice: productitem.foodprice ?? 120,
        ),
        SizedBox(height: 16),
        ProductItemReviewDes(rating: productitem.foodRating ?? 4),
        SizedBox(height: 16),
        Text(
          productitem.foodDescretion ??
              'تشمل الوجبه صدر من الدجاج الطازج و الارز مع اضافه السطلطات الجانبيه مع العيش ',

          style: AppStyle.styleSemiBold13(
            context,
          ).copyWith(color: const Color(0xff979899)),
        ),

        SizedBox(height: 16),
        ProductItemBodyExtraDataDes(
         
          title: 'وقت الاستلام',
          subTitle: 'من الساعه 8 صابحا ال 12 ظهرا',
          icon: Icons.alarm,

          wantedArrow: false,
        ),
        ProductItemBodyExtraDataDes(   onTap: () {
            UrlLauncherHelper.openUrl(productitem.resturantUrlLocation);
          },
          title: 'الموقع',
          subTitle: '${productitem.resturantLocation} بجوار بنك فيصل الاسلامي ',
          icon: Icons.location_on_outlined,
        ),
        ProductItemBodyExtraDataDes(
          onTap: () {
            UrlLauncherHelper.makePhoneCall('${productitem.resturantphoneNumber}');
          },
          title: 'التواصل',
          subTitle: '${productitem.resturantphoneNumber}',
          icon: Icons.call,
        ),
      ],
    );
  }
}
