import 'package:cvscore/core/helper/spacer.dart';
import 'package:flutter/material.dart';
import 'tip_card.dart';
import 'tips_header.dart';

class CvTipsSection extends StatelessWidget {
  const CvTipsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = <String>[
      "Keep your CV layout simple and ATS-friendly; avoid tables and complex designs.",
      "Customize your CV for each job by aligning keywords with the job description.",
      "Begin bullet points with strong action verbs to highlight achievements.",
      "Use measurable results to show impact (e.g., improved performance by 25%).",
      "Limit your CV length: one page for entry-level, up to two pages for senior roles.",
      "Write a concise professional summary tailored to the position you are applying for.",
      "Maintain consistent formatting across sections (fonts, spacing, headings).",
      "Group related technical skills instead of listing them randomly.",
      "Carefully proofread your CV to eliminate spelling and grammar mistakes.",
      "Save your CV using a clear and professional file name.",
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TipsHeader(
          title: "CV Tips",
          subtitle: "Quick guidelines to improve your CV and ATS score.",
        ),
        verticalSpace(10),
        ListView.separated(
          itemCount: tips.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (_, __) => verticalSpace(12),
          itemBuilder: (context, index) {
            return TipCard(index: index + 1, text: tips[index]);
          },
        ),
      ],
    );
  }
}
