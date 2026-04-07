import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/widgets/notication_icon_bottom.dart';
import 'package:otlob/feature/notification/presentation/views/notifiacation_view.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.wantedIconBack = false,
    this.wantedNotacationBottomIcon = false,
  });
  final String title;
  final bool wantedIconBack;
  final bool wantedNotacationBottomIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: AppBar(
        backgroundColor: Colors.transparent,
        leading: Visibility(
          visible: wantedIconBack,
          child: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),

        title: Text(
          title,
          style: AppStyle.styleBold19(
            context,
          ).copyWith(color: const Color(0xFF0C0D0D)),
        ),
        centerTitle: true,
        forceMaterialTransparency: true,

        actions: [
          Visibility(
            visible: wantedNotacationBottomIcon,
            child: NoticationIconBottom(
              onPressed: () {
                Navigator.pushNamed(context, NotificationView.routeName);
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
