import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:otlob/core/utils/app_style.dart';

class InActiveNavigationBarItem extends StatelessWidget {
  const InActiveNavigationBarItem({super.key, required this.inActiveIcon});

  final String inActiveIcon;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Center(child: SvgPicture.asset(inActiveIcon)),
    );
  }
}

class ActiveNavigationBarItem extends StatelessWidget {
  const ActiveNavigationBarItem({
    super.key,
    required this.activeIcon,
    required this.name,
  });
  final String activeIcon, name;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFeeeeee).withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Center(child: SvgPicture.asset(activeIcon)),
            ),

            SizedBox(width: 4),
            Text(name, style: AppStyle.styleSemiBold11(context)),

            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
