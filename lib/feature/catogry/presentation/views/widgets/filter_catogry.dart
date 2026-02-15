import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';

class FilerCatogry extends StatefulWidget {
  const FilerCatogry({super.key, this.onTap});
  final void Function()? onTap;

  @override
  State<FilerCatogry> createState() => _FilerCatogryState();
}

class _FilerCatogryState extends State<FilerCatogry> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'التصنيف علي حسب ',
          style: AppStyle.styleBold16(context).copyWith(color: Colors.black),
        ),
        GestureDetector(
          onTap: widget.onTap,
          child: Container(
            width: 44,
            height: 31,
            decoration: ShapeDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1, color: const Color(0x66CACECE)),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Center(child: SvgPicture.asset(Assets.imageFiltering)),
          ),
        ),
      ],
    );
  }
}
