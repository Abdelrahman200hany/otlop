import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:otlob/core/helpers/generate_routes.dart';
import 'package:otlob/core/services/bloc_observer.dart';
import 'package:otlob/core/services/servies_locator.dart';
import 'package:otlob/core/services/shared_preferense_singleton.dart';
import 'package:otlob/core/setting/manager/cubit/change_light_theme_cubit.dart';
import 'package:otlob/core/utils/app_color.dart';
import 'package:otlob/feature/cart/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:otlob/feature/splash/presentation/views/splash_view.dart';

import 'package:otlob/generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Prefs.init();
  setupServiceLocator();
  Bloc.observer = SimpleBlocObserver();

  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) => const Otlop(), // Wrap your app
    ),
  );
}

class Otlop extends StatelessWidget {
  const Otlop({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CartCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDark) {
          return MaterialApp(
            builder: DevicePreview.appBuilder,

            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            locale: const Locale('ar'),

            debugShowCheckedModeBanner: false,
            onGenerateRoute: onGenerateRoute,
            initialRoute: SplashView.routeName,

            theme: ThemeData(
              brightness: Brightness.light,
              colorScheme: ColorScheme.light(primary: AppColor.kPrimaryColor),
              scaffoldBackgroundColor: Colors.white,
            ),

            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.dark(primary: AppColor.kPrimaryColor),
            ),

            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          );
        },
      ),
    );
  }
}

// class Otlop extends StatelessWidget {
//   const Otlop({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => CartCubit(),
//       child: MaterialApp(
//         // locale: DevicePreview.locale(context),
//         builder: DevicePreview.appBuilder,

//         localizationsDelegates: [
//           S.delegate,
//           GlobalMaterialLocalizations.delegate,
//           GlobalWidgetsLocalizations.delegate,
//           GlobalCupertinoLocalizations.delegate,
//         ],
//         supportedLocales: S.delegate.supportedLocales,
//         locale: Locale('ar'),
//         debugShowCheckedModeBanner: false,

//         onGenerateRoute: onGenerateRoute,
//         initialRoute: SplashView.routeName,
//         theme: ThemeData(
//           colorScheme: ColorScheme.light(primary: AppColor.kPrimaryColor),
//           scaffoldBackgroundColor: Colors.white,
//         ),
//       ),
//     );
//   }
// }
