import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class CustomProfileSecDetails extends StatelessWidget {
  const CustomProfileSecDetails({
    super.key,
    required this.title,
    required this.image,
    this.onTap,
  });
  final String title, image;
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
            leading: SvgPicture.asset(image),
            title: Text(
              title,
              style: AppStyle.styleSemiBold16(
                context,
              ).copyWith(color: const Color(0xFF949D9E)),
            ),
            trailing: SvgPicture.asset(Assets.imageProfileArrowRight),
          ),
          Divider(color: const Color(0xFFE0E0E0), thickness: 1, height: 4),
        ],
      ),
    );
  }
}
