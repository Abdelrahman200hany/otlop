import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/core/widgets/custom_text_bottom.dart';
import 'package:otlob/core/widgets/custom_text_bottom_with_background.dart';
import 'package:otlob/feature/main_view/presentaion/views/main_view.dart';

class CheckOutOrderSeccessView extends StatelessWidget {
  const CheckOutOrderSeccessView({super.key});
  static const routeName = 'CheckOutOrderSeccessView';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'الدفع'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: Column(
          children: [
            SizedBox(height: 48),

            SizedBox(
              width: 120,
              height: 120,
              child: SvgPicture.asset(
                Assets.imageSeccessOrderRequest,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'تم بنجاح !',
              style: AppStyle.styleBold16(
                context,
              ).copyWith(color: Colors.black),
            ),
            SizedBox(height: 12),
            Text(
              'رقم الطلب : 1245789663#',
              style: AppStyle.styleSRegular13(context),
            ),

            Spacer(),
            CustomTextBottomWithBackground(text: 'تتبع الطلب'),
            SizedBox(height: 16),
            CustomTextBottom(
              text: 'الرئيسية',
              textColor: Colors.black,
              onPressed: () {
                Navigator.pushReplacementNamed(context, MainView.routeName);
              },
            ),
            SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
