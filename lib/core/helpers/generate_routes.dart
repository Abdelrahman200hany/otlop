import 'package:flutter/material.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/auth_view.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/create_new_password_view.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/forget_password_view.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/otp_view.dart';
import 'package:otlob/feature/auth_feature/presentaion/views/sign_up_view.dart';
import 'package:otlob/feature/home/presentation/views/home_view.dart';
import 'package:otlob/feature/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:otlob/feature/splash/presentation/views/splash_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case OnBoardingView.routeNAme:
      return MaterialPageRoute(builder: (context) => const OnBoardingView());
    case AuthView.routeName:
      return MaterialPageRoute(builder: (context) => const AuthView());
    case SignUPView.routeName:
      return MaterialPageRoute(builder: (context) => const SignUPView());
    case ForgetPassWordView.routeName:
      return MaterialPageRoute(
        builder: (context) => const ForgetPassWordView(),
      );
    case OtpView.routeName:
      return MaterialPageRoute(builder: (context) => const OtpView());
    case CreateNewPasswordView.routeName:
      return MaterialPageRoute(
        builder: (context) => const CreateNewPasswordView(),
      );
    case HomeView.routeName:
      return MaterialPageRoute(builder: (context) => const HomeView());

    default:
      return MaterialPageRoute(builder: (context) => const SplashView());
  }
}
