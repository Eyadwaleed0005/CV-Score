import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TipCard extends StatelessWidget {
  final int index;
  final String text;

  const TipCard({super.key, required this.index, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: ColorPalette.black),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30.w,
            height: 30.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorPalette.black.withOpacity(0.06),
            ),
            child: Text(
              "$index",
              style:Textstyles.font10blacksemiBold(),
            ),
          ),
          horizontalSpace(7),
          Expanded(
            child: Text(
              text,
              style: Textstyles.font10blacksemiBold(),
            ),
          ),
        ],
      ),
    );
  }
}
