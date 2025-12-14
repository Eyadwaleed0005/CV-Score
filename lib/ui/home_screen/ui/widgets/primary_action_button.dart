import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:cvscore/core/widgets/app_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryActionButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool enabled;

  const PrimaryActionButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = !enabled || isLoading;

    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: LinearGradient(
            colors: isDisabled
                ? [
                    const Color(0xFFFF6D1F).withValues(alpha: 0.5),
                    const Color(0xFFFF8A3D).withValues(alpha: 0.5),
                  ]
                : const [
                    Color(0xFFFF6D1F),
                    Color(0xFFFF8A3D),
                  ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: isDisabled
              ? []
              : [
                  BoxShadow(
                    color: ColorPalette.black.withValues(alpha: 0.18),
                    blurRadius: 18.r,
                    offset: const Offset(0, 10),
                  ),
                ],
        ),
        child: ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: isLoading
                ? const AppLoadingIndicator(
                    key: ValueKey('loader'),
                    color: Colors.white,
                    size: 22,
                    strokeWidth: 2.5,
                  )
                : Text(
                    title,
                    key: const ValueKey('text'),
                    style: Textstyles.font16whitebold(),
                  ),
          ),
        ),
      ),
    );
  }
}
