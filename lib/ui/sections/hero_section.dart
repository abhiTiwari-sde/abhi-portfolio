import 'package:abhishekportfolio/ui/widgets/typing_animation.dart';
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../widgets/custom_button.dart';
import '../widgets/social_icon_button.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onHireMe;
  final VoidCallback? onDownloadResume;

  const HeroSection({super.key, this.onHireMe, this.onDownloadResume});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 800;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 72, horizontal: 100),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: isMobile
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: isMobile ? 0 : 3,
            child: Column(
              crossAxisAlignment: isMobile
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                Text('HI, I AM', style: AppTextStyles.heroSubtitle),
                const SizedBox(height: 8),
                Text(
                  'Abhishek Tiwari',
                  style: AppTextStyles.heroTitle,
                  textAlign: isMobile ? TextAlign.center : TextAlign.left,
                ),
                const SizedBox(height: 8),
                Text(
                  'Flutter Developer',
                  style: AppTextStyles.titleMedium,
                  textAlign: isMobile ? TextAlign.center : TextAlign.left,
                ),
                const SizedBox(height: 18),
                TypingTextOnFocus(
                  text:
                      'Short, impactful tagline about what you do and the value you bring to teams and products.',
                  style: AppTextStyles.body,
                  textAlign: isMobile ? TextAlign.center : TextAlign.left,
                ),
                const SizedBox(height: 24),
                Wrap(
                  alignment: isMobile
                      ? WrapAlignment.center
                      : WrapAlignment.start,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    CustomButton(
                      label: 'Hire Me',
                      icon: Icons.mail_outline,
                      onPressed: onHireMe,
                    ),
                    CustomButton(
                      label: 'Download Resume',
                      icon: Icons.download,
                      type: CustomButtonType.secondary,
                      onPressed: onDownloadResume,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  children: [
                    SocialIconButton(
                      icon: Icons.email_outlined,
                      tooltip: 'Email',
                      onTap: () {
                        // TODO: Add mailto link
                      },
                    ),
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
              ],
            ),
          ),
          const SizedBox(width: 40, height: 40),
          Expanded(
            flex: isMobile ? 0 : 2,
            child: Center(
              child: Container(
                width: isMobile ? 180 : 220,
                height: isMobile ? 180 : 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.accentSoft, width: 2),
                  gradient: const LinearGradient(
                    colors: [Color(0x332196F3), Color(0x3364FFDA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  image: const DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/profile_placeholder.png'),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black54,
                      blurRadius: 30,
                      offset: Offset(0, 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
