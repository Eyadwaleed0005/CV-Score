import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'primary_action_button.dart';

class HomeActionSection extends StatelessWidget {
  final VoidCallback onPressed;

  const HomeActionSection({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color:ColorPalette.black),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
           Text(
            "Ready to analyze?",
            style: Textstyles.font12blackbold(),
          ),
          verticalSpace(5),
           Text(
            "Upload your CV and get a detailed ATS score.",
            style: Textstyles.font9grey600regular(),
          ),
          verticalSpace(12),
          PrimaryActionButton(title: "Upload CV", onPressed: onPressed), //buttom
        ],
      ),
    );
  }
}
