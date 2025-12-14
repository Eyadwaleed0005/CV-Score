import 'package:cvscore/core/helper/app_system_ui.dart';
import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/routes/app_images_routes.dart';
import 'package:cvscore/core/routes/route_names.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:cvscore/core/widgets/system_ui_wrapper.dart';
import 'package:cvscore/ui/start_screen/logic/cubit/start_screen_cubit.dart';
import 'package:cvscore/ui/start_screen/ui/widget/start_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SystemUiWrapper(
      style: AppSystemUi.dark(), 
      child: BlocProvider(
        create: (_) => StartScreenCubit(),
        child: Builder(
          builder: (context) {
            final startCubit = context.read<StartScreenCubit>();

            return Scaffold(
              backgroundColor: Colors.transparent,
              body: Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: ColorPalette.backgroundGradient,
                    ),
                  ),
                  Positioned(
                    top: -70.h,
                    left: -50.w,
                    child: Container(
                      width: 190.w,
                      height: 190.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorPalette.white.withOpacity(0.18),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -90.h,
                    right: -60.w,
                    child: Container(
                      width: 240.w,
                      height: 240.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorPalette.white.withOpacity(0.14),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 40.h,
                      ),
                      child: Column(
                        children: [
                          const Spacer(),
                          Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 18.w,
                                  vertical: 22.h,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24.r),
                                  color: Colors.white.withOpacity(0.16),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.28),
                                    width: 1,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 30.r,
                                      color: Colors.black.withOpacity(0.12),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                          width: 86.w,
                                          height: 86.w,
                                          padding: EdgeInsets.all(12.w),
                                          decoration: BoxDecoration(
                                            color: ColorPalette.white
                                                .withOpacity(0.18),
                                            borderRadius:
                                                BorderRadius.circular(20.r),
                                            border: Border.all(
                                              color: ColorPalette.white
                                                  .withOpacity(0.35),
                                              width: 1,
                                            ),
                                          ),
                                          child: Image.asset(
                                            AppImage().cvImage,
                                          ),
                                        )
                                        .animate()
                                        .fadeIn(duration: 600.ms)
                                        .scale(
                                          begin: const Offset(0.9, 0.9),
                                          end: const Offset(1, 1),
                                          duration: 600.ms,
                                        ),
                                    verticalSpace(14),
                                    Text(
                                          'CV Score',
                                          style:
                                              Textstyles.font25blackbold(),
                                        )
                                        .animate()
                                        .fadeIn(
                                            duration: 400.ms, delay: 150.ms)
                                        .moveY(
                                          begin: 14,
                                          end: 0,
                                          duration: 400.ms,
                                        ),
                                    verticalSpace(10),
                                    Text(
                                          'AI-powered CV analysis & scoring',
                                          style:
                                              Textstyles.font12blackbold(),
                                          textAlign: TextAlign.center,
                                        )
                                        .animate()
                                        .fadeIn(
                                            duration: 400.ms, delay: 300.ms)
                                        .moveY(
                                          begin: 14,
                                          end: 0,
                                          duration: 400.ms,
                                        ),
                                  ],
                                ),
                              )
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 100.ms)
                              .slideY(
                                  begin: 0.12,
                                  end: 0,
                                  duration: 500.ms),

                          const Spacer(),
                          StartButton(
                                onTap: () async {
                                  await startCubit.markAsViewed();
                                  Navigator.pushNamed(
                                    context,
                                    RouteNames.onBordingScreen,
                                  );
                                },
                              )
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 500.ms)
                              .slideY(
                                  begin: 0.2,
                                  end: 0,
                                  duration: 500.ms),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
