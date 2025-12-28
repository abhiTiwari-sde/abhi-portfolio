import 'package:flutter/material.dart';
import '../../constants/app_breakpoints.dart';
import '../../constants/app_colors.dart';
import '../widgets/responsive_scaffold.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/skills_section.dart';
import '../sections/projects_section.dart';
import '../sections/experience_section.dart';
import '../sections/contact_section.dart';
import '../sections/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();

  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < AppBreakpoints.mobileMax;

    final appBar = AppBar(
      backgroundColor: AppColors.background.withOpacity(0.95),
      elevation: 0,
      centerTitle: false,
      title: const Text('Abhishek Tiwari'),
      actions: isMobile
          ? null
          : [
              _NavButton(label: 'Home', onTap: () => _scrollTo(_heroKey)),
              _NavButton(label: 'About', onTap: () => _scrollTo(_aboutKey)),
              _NavButton(label: 'Skills', onTap: () => _scrollTo(_skillsKey)),
              _NavButton(
                label: 'Projects',
                onTap: () => _scrollTo(_projectsKey),
              ),
              _NavButton(
                label: 'Experience',
                onTap: () => _scrollTo(_experienceKey),
              ),
              _NavButton(label: 'Contact', onTap: () => _scrollTo(_contactKey)),
              const SizedBox(width: 12),
            ],
    );

    final drawer = Drawer(
      backgroundColor: AppColors.surface,
      child: ListView(
        children: [
          const DrawerHeader(child: Text('Abhishek Tiwari')),
          _NavTile(
            label: 'Home',
            onTap: () {
              Navigator.pop(context);
              _scrollTo(_heroKey);
            },
          ),
          _NavTile(
            label: 'About',
            onTap: () {
              Navigator.pop(context);
              _scrollTo(_aboutKey);
            },
          ),
          _NavTile(
            label: 'Skills',
            onTap: () {
              Navigator.pop(context);
              _scrollTo(_skillsKey);
            },
          ),
          _NavTile(
            label: 'Projects',
            onTap: () {
              Navigator.pop(context);
              _scrollTo(_projectsKey);
            },
          ),
          _NavTile(
            label: 'Experience',
            onTap: () {
              Navigator.pop(context);
              _scrollTo(_experienceKey);
            },
          ),
          _NavTile(
            label: 'Contact',
            onTap: () {
              Navigator.pop(context);
              _scrollTo(_contactKey);
            },
          ),
        ],
      ),
    );

    return ResponsiveScaffold(
      appBar: appBar,
      drawer: drawer,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF050816), Color(0xFF0B1120)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  // Hero
                  Container(
                    key: _heroKey,
                    child: HeroSection(
                      onHireMe: () => _scrollTo(_contactKey),
                      onDownloadResume: () {
                        // TODO: Add resume URL
                      },
                    ),
                  ),
                  // About
                  Container(
                    key: _aboutKey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 56,
                    ),
                    child: const AboutSection(),
                  ),
                  // Skills
                  Container(
                    key: _skillsKey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 56,
                    ),
                    child: const SkillsSection(),
                  ),
                  // Projects
                  Container(
                    key: _projectsKey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 56,
                    ),
                    child: const ProjectsSection(),
                  ),
                  // Experience
                  Container(
                    key: _experienceKey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 56,
                    ),
                    child: const ExperienceSection(),
                  ),
                  // Contact
                  Container(
                    key: _contactKey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 56,
                    ),
                    child: const ContactSection(),
                  ),
                  const FooterSection(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
      child: Text(label),
    );
  }
}

class _NavTile extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavTile({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text(label), onTap: onTap);
  }
}
