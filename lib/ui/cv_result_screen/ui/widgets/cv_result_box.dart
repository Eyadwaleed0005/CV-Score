import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CvResultBox extends StatelessWidget {
  final String result;

  const CvResultBox({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1F1F1F),
            Color(0xFF2A2A2A),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: ColorPalette.black.withValues(alpha: 0.25),
            blurRadius: 18.r,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: ColorPalette.black.withValues(alpha: 0.08),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Analysis Result',
                style: Textstyles.font12whitebold(),
              ),
            ),
            verticalSpace(18),
            Text(
              result,
              style: Textstyles.font12whitebold(),
            ),
          ],
        ),
      ),
    );
  }
}
