import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cvscore/core/style/app_color.dart';

class StartButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;

  const StartButton({
    super.key,
    required this.onTap,
    this.title = 'Get Started',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF6D1F),
              Color(0xFFFF8A3D),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: ColorPalette.black.withValues(alpha: 0.18),
              blurRadius: 18.r,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style:Textstyles.font16whitebold()
              ),
              horizontalSpace(10),
              Icon(Icons.arrow_forward_rounded,
                  color: ColorPalette.white, size: 20.sp),
            ],
          ),
        ),
      ),
    );
  }
}
