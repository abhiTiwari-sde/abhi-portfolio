import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: AppColors.background,
      child: Center(
        child: Text(
          '© $year Your Name. All rights reserved.',
          style: AppTextStyles.body.copyWith(fontSize: 12),
        ),
      ),
    );
  }
}
