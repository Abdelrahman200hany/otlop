import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/notication_icon_bottom.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: AppBar(
      
        // elevation: 0,
        backgroundColor: Colors.white,
          forceMaterialTransparency:true,
          // useDefaultSemanticsOrder:false,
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
          NoticationIconBottom(),
        ],
      ),
    );
  }

  @override
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
