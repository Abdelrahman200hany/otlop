import 'package:flutter/material.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/core/widgets/notication_icon_bottom.dart';
import 'package:otlob/feature/notification/presentation/views/notifiacation_view.dart';

// class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
//   const CustomHomeAppBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 10),
//       child: AppBar(
//         // elevation: 0,
//         backgroundColor: Colors.white,
//         forceMaterialTransparency: true,
//         // useDefaultSemanticsOrder:false,
//         leading: CircleAvatar(
//           radius: 10,
//           backgroundColor: AppColor.ksecondaryColor),
//         centerTitle: false,
//         title: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('صباح الخير !..', style: AppStyle.styleSRegular16(context)),
//             SizedBox(height: 2),
//             Text(
//               'عبدالرحمن هاني ',
//               style: AppStyle.styleBold16(
//                 context,
//               ).copyWith(color: Colors.black),
//             ),
//           ],
//         ),

//         actions: [NoticationIconBottom()],
//       ),
//     );
//   }

//   @override
//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// sliver app bar version

class CustomHomeSliverAppBar extends StatelessWidget {
  const CustomHomeSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.white,
      elevation: 0,

      // 🎨 الشكل
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,

      // 🧭 السلوك مع الاسكرول
      floating: true,
      snap: true,
      pinned: false,

      // 📏 الحجم
      toolbarHeight: kToolbarHeight,
      leading: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: CircleAvatar(
          radius: 10,
          backgroundImage: AssetImage(Assets.imageMyphoto),
        ),
      ),

      centerTitle: false,
      titleSpacing: 0,

      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('صباح الخير !..', style: AppStyle.styleSRegular16(context)),
          const SizedBox(height: 2),
          Text(
            'عبدالرحمن هاني ',
            style: AppStyle.styleBold16(context).copyWith(color: Colors.black),
          ),
        ],
      ),

      actions: [
        Padding(
          padding: EdgeInsets.only(right: 10),
          child: NoticationIconBottom(
            onPressed: () {
              Navigator.pushNamed(context, NotificationView.routeName);
            },
          ),
        ),
      ],
    );
  }
}
