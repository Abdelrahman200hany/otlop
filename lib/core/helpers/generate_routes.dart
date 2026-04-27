import 'package:flutter/material.dart';
import 'package:otlob/feature/auth/presentaion/views/create_new_password_view.dart';
import 'package:otlob/feature/auth/presentaion/views/forget_password_view.dart';
import 'package:otlob/feature/auth/presentaion/views/otp_view.dart';
import 'package:otlob/feature/auth/presentaion/views/sign_in_view.dart';
import 'package:otlob/feature/auth/presentaion/views/sign_up_view.dart';
import 'package:otlob/feature/cart/presentation/views/cart_view.dart';
import 'package:otlob/feature/catogry/presentation/views/catigry_view.dart';
import 'package:otlob/feature/check_out/presentation/views/check_out_view.dart';
import 'package:otlob/feature/check_out/presentation/views/widgets/complete_order_seccess_view.dart';
import 'package:otlob/feature/home/domain/entries/product_entitiy.dart';
import 'package:otlob/feature/home/presentation/views/home_view.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/about_sec_profile_view.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/my_orders_details_sec.dart';
import 'package:otlob/feature/profile/presentaion/views/widgets/personal_details_view_sec.dart';
import 'package:otlob/feature/main_view/presentaion/views/main_view.dart';
import 'package:otlob/feature/home/presentation/views/product_item_details_view.dart';
import 'package:otlob/feature/home/presentation/views/search_view.dart';
import 'package:otlob/feature/home/presentation/views/see_all_product.dart';
import 'package:otlob/feature/notification/presentation/views/notifiacation_view.dart';
import 'package:otlob/feature/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:otlob/feature/profile/presentaion/views/profile_view.dart';
import 'package:otlob/feature/splash/presentation/views/splash_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case OnBoardingView.routeNAme:
      return MaterialPageRoute(builder: (context) => const OnBoardingView());
    case SignInView.routeName:
      return MaterialPageRoute(builder: (context) => const SignInView());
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
    case MainView.routeName:
      return MaterialPageRoute(builder: (context) => const MainView());
    case CheckOutView.routeName:
      return MaterialPageRoute(builder: (context) => const CheckOutView());
    case SearchView.routeName:
      return MaterialPageRoute(builder: (context) => const SearchView());
    case CatogryView.routeName:
      return MaterialPageRoute(builder: (context) => const CatogryView());
    case SeeAllProduct.routeName:
      return MaterialPageRoute(
        builder: (context) => SeeAllProduct(
          productList: settings.arguments as List<ProductEntitiy>,
        ),
      );
    case ProductItemDetailsView.routeName:
      return MaterialPageRoute(
        builder: (context) => ProductItemDetailsView(
          producItem: settings.arguments as ProductEntitiy,
        ),
      );
    case ProfileView.routeName:
      return MaterialPageRoute(builder: (context) => const ProfileView());
    case CartView.routeName:
      return MaterialPageRoute(builder: (context) => const CartView());
    case PersonalDetailsViewSec.routeName:
      return MaterialPageRoute(
        builder: (context) => const PersonalDetailsViewSec(),
      );
    case MyOrderProfileViewSec.routeName:
      return MaterialPageRoute(
        builder: (context) => const MyOrderProfileViewSec(),
      );
    case AboutProfileSecView.routeName:
      return MaterialPageRoute(
        builder: (context) => const AboutProfileSecView(),
      );
    case CheckOutOrderSeccessView.routeName:
      return MaterialPageRoute(
        builder: (context) => const CheckOutOrderSeccessView(),
      );

    case NotificationView.routeName:
      return MaterialPageRoute(builder: (context) => const NotificationView());
    default:
      return MaterialPageRoute(builder: (context) => const SplashView());
  }
}
