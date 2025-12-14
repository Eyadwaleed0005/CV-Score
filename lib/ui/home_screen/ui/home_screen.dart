import 'package:cvscore/core/helper/app_system_ui.dart';
import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/ui/home_screen/logic/cubit/home_screen_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'widgets/cv_tips_section.dart';
import 'widgets/home_action_section.dart';
import 'widgets/send_cv_popup.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/widgets/system_ui_wrapper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openSendPopup(BuildContext context) {
    final cubit = context.read<HomeScreenCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const SendCvPopup()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeScreenCubit(),
      child: Builder(
        builder: (context) {
          return SystemUiWrapper(
            style: AppSystemUi.dark(),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Container(
                decoration: const BoxDecoration(
                  gradient: ColorPalette.backgroundGradient,
                ),
                child: SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      vertical: 24.h,
                      horizontal: 15.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const CvTipsSection(),
                        verticalSpace(22),
                        HomeActionSection(
                          onPressed: () => _openSendPopup(context),
                        ),
                        verticalSpace(16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
