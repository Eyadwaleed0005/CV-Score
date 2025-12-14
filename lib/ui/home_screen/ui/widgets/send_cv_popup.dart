import 'package:cvscore/core/routes/app_images_routes.dart';
import 'package:cvscore/ui/home_screen/logic/cubit/home_screen_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:cvscore/core/routes/route_names.dart';
import 'package:cvscore/core/widgets/animation_box.dart';
import 'package:cvscore/ui/home_screen/ui/widgets/primary_action_button.dart';

class SendCvPopup extends StatefulWidget {
  const SendCvPopup({super.key});

  @override
  State<SendCvPopup> createState() => _SendCvPopupState();
}

class _SendCvPopupState extends State<SendCvPopup> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _hasText => _controller.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 18.h),
          decoration: BoxDecoration(
            color: ColorPalette.black.withValues(alpha: 0.92),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: BlocListener<HomeScreenCubit, HomeScreenState>(
            listener: (context, state) {
              if (state is HomeSuccess) {
                if (!context.mounted) return;
                Navigator.pop(context);
                Navigator.of(context).pushNamed(
                  RouteNames.cvResultScreen,
                  arguments: state.response,
                );
              }

              if (state is HomeFailure) {
                if (!context.mounted) return;
                showBlockingAnimation(
                  context: context,
                  message: state.message,
                  animationAsset: AppImage().errorAnimation,
                  autoClose: true,
                  duration: const Duration(seconds: 2),
                );
              }
            },
            child: BlocBuilder<HomeScreenCubit, HomeScreenState>(
              builder: (context, state) {
                final cubit = context.read<HomeScreenCubit>();
                final isLoading = state is HomeLoading;

                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 48.w,
                          height: 5.h,
                          margin: EdgeInsets.only(bottom: 14.h),
                          decoration: BoxDecoration(
                            color: ColorPalette.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                        ),
                      ),
                      Text(
                        'Write your Cv',
                        style: Textstyles.font16whitebold(),
                      ),
                      verticalSpace(12),

                      /// ✅ هنا التعديل: نخلي handle + selection نفس لون المؤشر
                      Theme(
                        data: Theme.of(context).copyWith(
                          textSelectionTheme: TextSelectionThemeData(
                            cursorColor: ColorPalette.orange,
                            selectionHandleColor: ColorPalette.orange,
                            selectionColor:
                                ColorPalette.orange.withValues(alpha: 0.25),
                          ),
                        ),
                        child: TextField(
                          controller: _controller,
                          maxLines: 4,
                          onChanged: (_) => setState(() {}),
                          style: Textstyles.font11whiteregular(),
                          cursorColor: ColorPalette.orange,
                          decoration: InputDecoration(
                            hintText: 'Enter Cv here...',
                            hintStyle:
                                Textstyles.font11whiteregular().copyWith(
                              color: Colors.white54,
                            ),
                            filled: true,
                            fillColor:
                                ColorPalette.white.withValues(alpha: 0.08),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),

                      verticalSpace(16),
                      PrimaryActionButton(
                        title: 'Send',
                        enabled: _hasText,
                        isLoading: isLoading,
                        onPressed: _hasText
                            ? () {
                                FocusScope.of(context).unfocus();
                                cubit.sendText(_controller.text);
                              }
                            : null,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
