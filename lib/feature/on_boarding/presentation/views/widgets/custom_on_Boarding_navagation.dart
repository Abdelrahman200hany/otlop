
import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/services/shared_preferense_singleton.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/auth_view.dart';

class NavigationOnBoadingBottom extends StatelessWidget {
  const NavigationOnBoadingBottom({
    super.key,
    required this.currentpage,
    required this.controller,
  });

  final int currentpage;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: () {
            Prefs.setBool(kOnBoadrdingViewSeen,true);
    
            Navigator.pushReplacementNamed(context, AuthView.routeName);
          },
          child: Text(
            'تخط',
            style: AppStyle.styleBold19(
              context,
            ).copyWith(color: AppColor.kPrimaryColordark),
          ),
        ),
        Spacer(),
        Visibility(
          visible: currentpage == 1 ? false : true,
          child: IconButton(
            onPressed: () {
              controller.nextPage(
                duration: Duration(milliseconds: 30),
                curve: Curves.bounceIn,
              );
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              color: AppColor.kPrimaryColordark,
            ),
          ),
        ),
      ],
    );
  }
}
