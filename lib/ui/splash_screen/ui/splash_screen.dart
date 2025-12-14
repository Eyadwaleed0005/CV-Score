import 'package:cvscore/core/helper/app_system_ui.dart';
import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/routes/app_images_routes.dart';
import 'package:cvscore/core/routes/route_names.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:cvscore/core/widgets/system_ui_wrapper.dart';
import 'package:cvscore/ui/splash_screen/logic/cubit/splash_screen_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SystemUiWrapper(
      style: AppSystemUi.dark(),
      child: BlocProvider(
        create: (_) => SplashScreenCubit()..checkFirstTime(),
        child: BlocListener<SplashScreenCubit, SplashScreenState>(
          listener: (context, state) {
            if (state is SplashShowOnBoarding) {
              Navigator.pushReplacementNamed(context, RouteNames.startScreen);
            } else if (state is SplashShowHome) {
              Navigator.pushReplacementNamed(context, RouteNames.homeScreen);
            }
          },
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Container(
              decoration: const BoxDecoration(
                gradient: ColorPalette.backgroundGradient,
              ),
              child: SafeArea(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                            width: 100.w,
                            height: 100.w,
                            padding: EdgeInsets.all(14.w),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: ColorPalette.black,
                                width: 2.w,
                              ),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Center(
                              child: Image.asset(
                                AppImage().removeBackgroundLogo,
                                width: 200.w,
                                height: 200.h,
                              ),
                            ),
                          )
                          .animate()
                          .fadeIn(duration: 600.ms)
                          .slideY(begin: 0.3, end: 0, duration: 600.ms),
                      verticalSpace(16),
                      Text(
                            'CV Score',
                            style: Textstyles.font25blackbold(),
                            textAlign: TextAlign.center,
                          )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: 200.ms)
                          .moveY(begin: 20, end: 0, duration: 400.ms),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
