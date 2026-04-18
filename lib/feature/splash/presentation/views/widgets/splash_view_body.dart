import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/services/shared_preferense_singleton.dart';
import 'package:otlob/core/utils/assets.dart';
import 'package:otlob/feature/auth/presentaion/views/sign_in_view.dart';
import 'package:otlob/feature/on_boarding/presentation/views/on_boarding_view.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();
    splashNavigation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ZoomIn(
          curve: Curves.bounceIn,
          duration: Duration(seconds: 3),
          child: SizedBox(
            height: 300,
            width: 300,
            child: Image.asset(Assets.imageLogo2, fit: BoxFit.scaleDown),
          ),
        ),
      ),
    );
  }

  void splashNavigation() {
    Future.delayed(Duration(seconds: 4), () {
      bool isOnBoardingSeen = Prefs.getBool(
        kOnBoadrdingViewSeen,
      ); //get from shared pref
      if (isOnBoardingSeen) {
        Navigator.pushReplacementNamed(context, SignInView.routeName);
        return;
      } else {
        Navigator.pushReplacementNamed(context, OnBoardingView.routeNAme);
      }
    });
  }
}
