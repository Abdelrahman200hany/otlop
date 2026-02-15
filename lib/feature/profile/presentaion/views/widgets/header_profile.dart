
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class Headerprofile extends StatelessWidget {
  const Headerprofile({super.key, this.onTap});
  final void Function()? onTap;
  

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF9FAFA),
                  // borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: AssetImage(Assets.imageMyphoto),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          
              Positioned(
                left: 0,
                right: 0,
                bottom: -15,
          
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: SvgPicture.asset(Assets.imageCamera)),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            Text(
              'أحمد ياسر',
              style: AppStyle.styleBold13(
                context,
              ).copyWith(color: Colors.black),
            ),

            SizedBox(height: 6),
            Text('mail@mail.com', style: AppStyle.styleSRegular13(context)),
          ],
        ),
      ],
    );
  }
}
