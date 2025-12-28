import 'package:flutter/material.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_colors.dart';
import '../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'About Me',
          subtitle: 'A short introduction about who you are and what you do.',
        ),
        const SizedBox(height: 16),
        Text(
          'Write a concise bio here describing your experience, focus areas, and what makes your work unique. '
          'Keep it to 3–4 lines for readability, focusing on impact and outcomes.',
          style: AppTextStyles.body,
        ),
        const SizedBox(height: 12),
        Text(
          'This template is fully customizable — replace this text with your story, achievements, and your favorite technologies.',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
