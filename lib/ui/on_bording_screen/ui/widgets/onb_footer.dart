import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:cvscore/core/helper/spacer.dart';

class OnbFooter extends StatelessWidget {
  final int currentIndex;
  final int totalPages;
  final bool isLast;
  final VoidCallback onContinue;

  const OnbFooter({
    super.key,
    required this.currentIndex,
    required this.totalPages,
    required this.isLast,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            totalPages,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              width: i == currentIndex ? 18.w : 8.w,
              height: 8.w,
              decoration: BoxDecoration(
                color: ColorPalette.black.withOpacity(
                  i == currentIndex ? 1 : 0.45,
                ),
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 400.ms, delay: 300.ms)
            .slideY(begin: 0.15, end: 0, duration: 400.ms),

        verticalSpace(28),

        GestureDetector(
          onTap: onContinue,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            decoration: BoxDecoration(
              color: ColorPalette.orange,
              borderRadius: BorderRadius.circular(32.r), 
              boxShadow: [
                BoxShadow(
                  color: ColorPalette.orange.withOpacity(0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isLast ? 'Get Started' : 'Continue',
                  style: Textstyles.font19whiteregular(),
                ),
                horizontalSpace(8),
                Icon(
                  isLast ? Icons.check_circle_rounded : Icons.arrow_forward_rounded,
                  color: ColorPalette.white,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 600.ms)
            .slideY(begin: 0.2, end: 0, duration: 500.ms),
      ],
    );
  }
}
