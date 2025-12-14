import 'package:cvscore/ui/cv_result_screen/ui/cv_result_screen.dart';
import 'package:cvscore/ui/home_screen/data/model/cv_analysis_response.dart';
import 'package:cvscore/ui/home_screen/ui/home_screen.dart';
import 'package:cvscore/ui/on_bording_screen/ui/on_bording_screen.dart';
import 'package:cvscore/ui/splash_screen/ui/splash_screen.dart';
import 'package:cvscore/ui/start_screen/ui/start_screen.dart';
import 'package:flutter/material.dart';
import 'route_names.dart';

class AppRoutes {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.startScreen:
        return MaterialPageRoute(builder: (_) => const StartScreen());

      case RouteNames.onBordingScreen:
        return MaterialPageRoute(builder: (_) => const OnBordingScreen());

      case RouteNames.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case RouteNames.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case RouteNames.cvResultScreen: 
        final args = settings.arguments as CvAnalysisResponse;
        return MaterialPageRoute(
          builder: (_) => CvResultScreen(response: args),
        );
    }
    return null;
  }
}
