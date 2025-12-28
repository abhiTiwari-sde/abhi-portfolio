import 'package:flutter/material.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_colors.dart';
import '../widgets/section_title.dart';
import '../widgets/contact_form.dart';
import '../widgets/social_icon_button.dart';


class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Contact',
          subtitle: 'Let’s discuss opportunities, projects, or collaborations.',
        ),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: const ContactForm(),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Email',
                    style: AppTextStyles.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'youremail@example.com',
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Social',
                    style: AppTextStyles.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    children: [
                      SocialIconButton(
                        icon: Icons.linked_camera_outlined,
                        tooltip: 'LinkedIn',
                        onTap: () {},
                      ),
                      SocialIconButton(
                        icon: Icons.code,
                        tooltip: 'GitHub',
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Feel free to reach out for freelance work, consulting, or just to say hi.',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
