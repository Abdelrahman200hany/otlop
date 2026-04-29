import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, this.onChanged});
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Card(
        shadowColor: Colors.black.withValues(alpha: 0.2),
        elevation: 1.5,
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: 'ابحث عن.......',
            hintStyle: AppStyle.styleSRegular13(context),
            prefixIcon: Icon(Icons.search, color: AppColor.kPrimaryColordark),
            suffixIcon: FittedBox(
              fit: BoxFit.scaleDown,
              child: SvgPicture.asset(Assets.imageSearchfilter),
            ),
            enabledBorder: buildBorder(),
            border: buildBorder(),
            focusedBorder: buildBorder(),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder buildBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: BorderSide(color: Colors.white),
  );
}
