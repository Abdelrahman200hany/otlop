import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/widgets/notice_tag_widget.dart';

class ProductItemPicDes extends StatelessWidget {
  const ProductItemPicDes({super.key, required this.productitem});
  final ProductEntitiy productitem;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: MediaQuery.sizeOf(context).height * 0.35,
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
          ),
        ),
        Positioned(
          bottom: -5,
          left: 0,
          right: 0,
          child: Container(
            width: double.infinity,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(64),
                topRight: Radius.circular(64),
              ),
            ),
          ),
        ),
        Positioned(
          left: 8,
          bottom: 90,
          child: NoticeTag(
            iconColor: AppColor.kPrimaryColor,
            titleColor: Colors.grey,
            backGroundcolor: Colors.white,
            icons: Icons.location_on_outlined,
            title: 'استلام فقط ',
          ),
        ),
        Positioned(
          left: 8,
          bottom: 30,
          child: NoticeTag(
            iconColor: Colors.white,
            titleColor: Colors.white,
            backGroundcolor: AppColor.kPrimaryColor,
            icons: Icons.shopping_bag_rounded,
            title: '${productitem.quntity} وجبات فقط ',
          ),
        ),
        Positioned(
          right: 8,
          top: 40,
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: Colors.black.withValues(alpha: 0.5),
                width: 0.4,
              ),
            ),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },

                child: Icon(Icons.arrow_back, weight: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
