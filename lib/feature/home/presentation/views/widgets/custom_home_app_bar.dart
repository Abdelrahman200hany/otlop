import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: AppBar(
        leading: Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        centerTitle: false,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('صباح الخير !..', style: AppStyle.styleSRegular16(context)),
            SizedBox(height: 2),
            Text(
              'عبدالرحمن هاني ',
              style: AppStyle.styleBold16(
                context,
              ).copyWith(color: Colors.black),
            ),
          ],
        ),

        actions: [
          Container(
            height: 33,
            width: 33,
            decoration: ShapeDecoration(
              color: const Color(0xFFEEF8ED),
              shape: OvalBorder(),
            ),
            child: Center(
              child: IconButton(
                onPressed: () {},
                icon: SvgPicture.asset(Assets.imageClock),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
