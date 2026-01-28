import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PaymentVisaOptions extends StatelessWidget {
  const PaymentVisaOptions({
    super.key,
    this.onTap,
    required this.image,
    required this.backGroundColor,
  });
  final void Function()? onTap;
  final String image;
  final Color backGroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 48,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0x14B7B7B7),
              blurRadius: 20,
              offset: Offset(0, 2),
              spreadRadius: 0,
            ),
          ],
          color: backGroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.black.withValues(alpha: 0.3),
            width: 1,
          ),
        ),

        child: Center(child: SvgPicture.asset(image)),
      ),
    );
  }
}
