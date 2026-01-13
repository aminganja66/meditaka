import 'package:flutter/material.dart';
import 'package:meditaka/core/const/app_colors.dart';
import 'package:meditaka/core/styles/font_styles.dart';

class HomeTitleText extends StatelessWidget {
  const HomeTitleText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Hi John!',
          style: AppFontStyles.boldPtSerifTextStyle(
            fontSize: 36,
            color: AppColors.whiteTextColor,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'How are you feeling today ?',
          style: AppFontStyles.regularPtSansTextStyle(
            fontSize: 22,
            color: AppColors.deeoGrayTexrColor,
          ),
        ),
      ],
    );
  }
}
