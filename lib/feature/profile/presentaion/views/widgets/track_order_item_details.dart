
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class TrackOrderItemDetails extends StatelessWidget {
  const TrackOrderItemDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.white),
      ),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      collapsedBackgroundColor: const Color(0x7FF2F3F3),
      backgroundColor: const Color(0x7FF2F3F3),
      leading: Container(
        height: 66,
        width: 66,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFEBF9F1),
        ),
        child: Center(child: SvgPicture.asset(Assets.imageProfileBox)),
      ),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'طلب رقم: 1234567#',
            style: AppStyle.styleBold13(context).copyWith(color: Colors.black),
          ),
          SizedBox(height: 4),
          Text(
            'تم الطلب :22 مارس ,2024',
            style: AppStyle.styleSRegular13(context),
          ),
        ],
      ),
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text('عدد الطلبات: ', style: AppStyle.styleSRegular13(context)),
          SizedBox(width: 2),
          Text(
            '2',
            style: AppStyle.styleBold13(context).copyWith(color: Colors.black),
          ),
          SizedBox(width: 12),
          Text(
            '300 جنية',
            style: AppStyle.styleSemiBold16(
              context,
            ).copyWith(color: Colors.black),
          ),
        ],
      ),
      children: [
        Divider(
          height: 2,
          color: AppColor.kGreyAppColor,
          endIndent: 8,
          indent: 8,
        ),
        SizedBox(height: 8),
        OrderState(title: 'الطلب قد الانتظار'),

        OrderState(title: 'قبول الطلب'),

        OrderState(title: 'تم استلام الطلب'),
      ],
    );
  }
}

class OrderState extends StatelessWidget {
  const OrderState({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHoriztailPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 4),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.kPrimaryColordark,
                ),
              ),
              SizedBox(
                height: 24,
                child: VerticalDivider(
                  color: AppColor.kPrimaryColordark,
                  thickness: 1,
                ),
              ),
            ],
          ),
          SizedBox(width: 4),
          Text(
            title,
            style: AppStyle.styleSemiBold13(
              context,
            ).copyWith(color: Colors.black),
          ),
          Spacer(),
          Text(
            '22 مارس , 2024',
            style: AppStyle.styleSemiBold13(
              context,
            ).copyWith(color: AppColor.kGreyAppColor),
          ),
        ],
      ),
    );
  }
}
