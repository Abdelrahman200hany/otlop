import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otlob/core/consts/consts.dart';
import 'package:otlob/core/services/shared_preferense_singleton.dart';


class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(Prefs.getBool(isDarkMode));

  void toggleTheme() {
    final newValue = !state;

    Prefs.setBool(isDarkMode, newValue);

    emit(newValue);
  }

  void setDarkMode(bool value) {
    Prefs.setBool(isDarkMode, value);
    emit(value);
  }
}