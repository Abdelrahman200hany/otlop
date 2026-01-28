import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/core/utils/app_style.dart';

class ShippingViewItem extends StatelessWidget {
  const ShippingViewItem({
    super.key,
    required this.isSelected,
    required this.title,
    required this.subtile,
    required this.price,
    this.onTap,
  });
  final bool isSelected;
  final String title, subtile, price;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,

        padding: const EdgeInsets.only(
          top: 16,
          left: 13,
          right: 28,
          bottom: 16,
        ),
        decoration: ShapeDecoration(
          color: const Color(0x33D9D9D9),

          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1,
              color: isSelected
                  ? const Color(0xFF1B5E37) /* Green1-500 */
                  : const Color(0xFFE0E0E0) /* Grayscale-200 */,
            ),

            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                width: 18,
                height: 18,
                decoration: ShapeDecoration(
                  color: isSelected
                      ? AppColor.kPrimaryColordark
                      : Colors.transparent,

                  shape: OvalBorder(
                    side: BorderSide(
                      width: 1,
                      color: const Color(0xFF949D9E) /* Grayscale-400 */,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppStyle.styleSemiBold13(
                      context,
                    ).copyWith(color: Colors.black),
                  ),
                  SizedBox(height: 6),
                  Text(
                    subtile,

                    style: AppStyle.styleSRegular13(
                      context,
                    ).copyWith(color: Colors.black.withValues(alpha: 0.5)),
                  ),
                ],
              ),
              Spacer(),
              Center(
                child: Text(
                  '$price  ج.م',
                  style: AppStyle.styleBold16(
                    context,
                  ).copyWith(color: AppColor.kPrimaryColordark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
