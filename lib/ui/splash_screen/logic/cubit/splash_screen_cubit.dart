// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:cvscore/core/local/shared_preference_keys.dart';
import 'package:cvscore/core/local/shared_preferences.dart';
import 'package:meta/meta.dart';
part 'splash_screen_state.dart';

class SplashScreenCubit extends Cubit<SplashScreenState> {
  SplashScreenCubit() : super(SplashScreenInitial());

  Future<void> checkFirstTime() async {
    emit(SplashScreenLoading());

    await Future.delayed(const Duration(seconds: 2));

    bool viewed =
        await SharedPreferencesHelper.getBool(
          key: SharedPreferenceKeys.startScreenViewed,
        ) ??
        false;

    if (!viewed) {
      emit(SplashShowOnBoarding());
    } else {
      emit(SplashShowHome());
    }
  }
}
