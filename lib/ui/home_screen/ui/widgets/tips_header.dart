import 'package:cvscore/core/helper/spacer.dart';
import 'package:cvscore/core/style/textstyles.dart';
import 'package:flutter/material.dart';

class TipsHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const TipsHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Textstyles.font15blackBold()
        ),
        verticalSpace(6),
        Text(
          subtitle,
          style: Textstyles.font10grey600medium()
        ),
      ],
    );
  }
}
