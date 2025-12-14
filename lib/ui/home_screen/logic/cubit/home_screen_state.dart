part of 'home_screen_cubit.dart';

@immutable
abstract class HomeScreenState {
  const HomeScreenState();
}

class HomeInitial extends HomeScreenState {
  const HomeInitial();
}

class HomeLoading extends HomeScreenState {
  const HomeLoading();
}

class HomeSuccess extends HomeScreenState {
  final CvAnalysisResponse response;

  const HomeSuccess(this.response);
}

class HomeFailure extends HomeScreenState {
  final String message;

  const HomeFailure(this.message);
}
