import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/setting/manager/cubit/change_light_theme_cubit.dart';
import 'package:otlob/core/utils/app_style.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/core/widgets/custom_app_bar.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/about_sec_profile_view.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/header_profile.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/my_orders_details_sec.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/personal_details_view_sec.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/sec_profile_body.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/sec_profile_body_with_switch_bottom.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'حسابي'),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHoriztailPadding,
          vertical: 10,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Headerprofile(),
              SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'عام',
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(color: const Color(0xFF0C0D0D)),
                ),
              ),
              SizedBox(height: 16),
              CustomProfileSecDetails(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    PersonalDetailsViewSec.routeName,
                  );
                },
                title: 'الملف الشخصي',
                image: Assets.imageProfileUser,
              ),
              CustomProfileSecDetails(
                onTap: () {
                  Navigator.pushNamed(context, MyOrderProfileViewSec.routeName);
                },
                title: 'طلباتي',
                image: Assets.imageProfileBox,
              ),
              CustomProfileSecDetails(
                title: 'المدفوعات',
                image: Assets.imageProfileEmptyWallet,
              ),
              CustomProfileSecDetails(
                title: 'المفضلة',
                image: Assets.imageProfileHeart,
              ),
              CustomProfileSecDetailswithSwitchBottom(
                image: Assets.imageProfileNotification,
                title: 'الإشعارات',
              ),
              CustomProfileSecDetails(
                title: 'اللغة',
                image: Assets.imageProfileGlobal,
              ),
              CustomProfileSecDetailswithSwitchBottom(
                onTap: () {
                  context.read<ThemeCubit>().toggleTheme(); 
                },
                image: Assets.imageProfileMagicpen,
                title: 'الوضع',
              ),
              SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'المساعده',
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(color: const Color(0xFF0C0D0D)),
                ),
              ),
              CustomProfileSecDetails(
                onTap: () {
                  Navigator.pushNamed(context, AboutProfileSecView.routeName);
                },
                image: Assets.imageProfileInfoCircle,
                title: 'من نحن',
              ),

              CustomProfileSecDetails(
                image: Assets.imageOutlineExit,
                title: 'تسجيل الخروج ',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
