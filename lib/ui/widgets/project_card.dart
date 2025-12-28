import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String> techStack;
  final VoidCallback? onGithubTap;
  final VoidCallback? onLiveDemoTap;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.techStack,
    this.onGithubTap,
    this.onLiveDemoTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 18,
              offset: Offset(0, 14),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.titleMedium),
            const SizedBox(height: 8),
            Text(
              description,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: techStack
                  .map(
                    (t) => Chip(
                      label: Text(
                        t,
                        style: AppTextStyles.chip.copyWith(fontSize: 12),
                      ),
                      backgroundColor: AppColors.surfaceLight,
                      side: const BorderSide(color: AppColors.border),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onGithubTap,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.accent,
                  ),
                  icon: const Icon(Icons.code, size: 18),
                  label: const Text('GitHub'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: onLiveDemoTap,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.textSecondary,
                  ),
                  icon: const Icon(Icons.open_in_new, size: 18),
                  label: const Text('Live Demo'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
