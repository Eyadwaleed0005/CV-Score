import 'package:bloc/bloc.dart';
import 'package:cvscore/core/routes/app_images_routes.dart';
import 'package:cvscore/core/routes/route_names.dart';
import 'package:flutter/material.dart';

import 'on_bording_screen_state.dart';

class OnBordingScreenCubit extends Cubit<OnBordingScreenState> {
  OnBordingScreenCubit() : super(const OnBordingScreenState(index: 0));

  final PageController controller = PageController();

  final List<Map<String, String>> pages = [
  {
    'image': AppImage().cvImage,
    'title': 'Upload Your CV',
    'subtitle': 'Get an instant AI-powered CV score.',
  },
  {
    'image': AppImage().correctOrWrongCv,
    'title': 'Analyze Your CV',
    'subtitle': 'Discover strengths and areas to improve.',
  },
  {
    'image': AppImage().job,
    'title': 'Boost Your Chances',
    'subtitle': 'Improve your CV and stand out to employers.',
  },
];

  int get lastIndex => pages.length - 1;
  bool get isLast => state.index == lastIndex;

  void onPageChanged(int i) {
    emit(state.copyWith(index: i, action: OnbAction.none));
  }

  Future<void> onContinue() async {
    if (!isLast) {
      await controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      return;
    }
    emit(state.copyWith(action: OnbAction.navigateLogin));
  }

  Future<void> onSkip(BuildContext context) async {
    Navigator.pushReplacementNamed(context, RouteNames.homeScreen);
  }

  @override
  Future<void> close() async {
    controller.dispose();
    return super.close();
  }
}
