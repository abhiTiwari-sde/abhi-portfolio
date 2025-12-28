import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.sectionTitle,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Container(
            width: 48,
            height: 2,
            color: AppColors.accent,
          ),
          const SizedBox(height: 12),
          Text(
            subtitle!,
            style: AppTextStyles.body,
          ),
        ],
      ],
    );
  }
}
