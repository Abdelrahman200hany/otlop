import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class ProductItemBodyExtraDataDes extends StatelessWidget {
  const ProductItemBodyExtraDataDes({
    super.key,
    required this.title,
    required this.icon,
    this.wantedArrow = true,
    required this.subTitle,
    this.onTap,
  });
  final String title, subTitle;

  final IconData icon;
  final bool wantedArrow;
final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: const Color(0xFF949D9E).withValues(alpha: 0.2),
              ),
              child: Center(child: Icon(icon, color: AppColor.kPrimaryColor)),
            ),

            title: Text(
              title,
              style: AppStyle.styleSRegular16(
                context,
              ).copyWith(color: Colors.black),
            ),
            subtitle: Text(
              subTitle,
              style: AppStyle.styleSemiBold16(
                context,
              ).copyWith(color: const Color(0xFF949D9E)),
            ),
            trailing: Visibility(
              visible: wantedArrow,
              maintainAnimation: true,
              maintainState: true,
              maintainSemantics: true,
              maintainInteractivity: true,
              maintainSize: true,
              replacement: SizedBox(),

              child: SvgPicture.asset(Assets.imageProfileArrowRight),
            ),
          ),
          Divider(color: const Color(0xFFE0E0E0), thickness: 1, height: 4),
        ],
      ),
    );
  }
}
