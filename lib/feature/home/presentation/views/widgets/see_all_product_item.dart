import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/home/presentation/views/widgets/restorant_logo.dart';

class SeeAllProductItem extends StatelessWidget {
  const SeeAllProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1.0,
        ),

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
                  child: ResturantLogo(),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 4, right: 4),
            child: Text(
              'بيتزا مارجريتا',
              style: AppStyle.styleBold16(
                context,
              ).copyWith(color: Colors.black),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Text(
              '200',
              style: AppStyle.styleSRegular16(
                context,
              ).copyWith(color: AppColor.ksecondaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
