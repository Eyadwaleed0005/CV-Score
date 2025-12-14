import 'package:cvscore/core/helper/app_system_ui.dart';
import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/app_color.dart';
import 'package:cvscore/core/widgets/system_ui_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cvscore/ui/home_screen/data/model/cv_analysis_response.dart';
import 'widgets/cv_result_box.dart';
import 'widgets/cv_back_button.dart';

class CvResultScreen extends StatelessWidget {
  final CvAnalysisResponse response;

  const CvResultScreen({
    super.key,
    required this.response,
  });

  @override
  Widget build(BuildContext context) {
    return SystemUiWrapper(
      style: AppSystemUi.dark(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
          decoration: const BoxDecoration(
            gradient: ColorPalette.backgroundGradient,
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 24.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CvResultBox(result: response.result),
                  verticalSpace(32),
                  CvBackButton(
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
