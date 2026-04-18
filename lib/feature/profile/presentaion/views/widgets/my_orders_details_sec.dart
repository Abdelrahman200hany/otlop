import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/track_order_item_details.dart';

class MyOrderProfileViewSec extends StatelessWidget {
  const MyOrderProfileViewSec({super.key});
  static const routeName = 'MyOrderProfileViewSec';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'طلباتي', wantedIconBack: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: kHoriztailPadding),
        child: ListView(
          children: [
            SizedBox(height: 36),
            TrackOrderItemDetails(),
            SizedBox(height: 14),
            TrackOrderItemDetails(),
            SizedBox(height: 14),
            TrackOrderItemDetails(),
            SizedBox(height: 14),
            TrackOrderItemDetails(),
          ],
        ),
      ),
    );
  }
}
