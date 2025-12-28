import 'package:flutter/material.dart';
import '../../constants/app_breakpoints.dart';
import '../widgets/section_title.dart';
import '../widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < AppBreakpoints.mobileMax;
    final bool isTablet =
        width >= AppBreakpoints.mobileMax && width < AppBreakpoints.tabletMax;

    final crossAxisCount = isMobile
        ? 1
        : isTablet
            ? 2
            : 3;

    final projects = [
      {
        'title': 'Project One',
        'description':
            'Short one-line description about the project, its purpose, and the value it provides.',
        'tech': ['Flutter', 'Firebase', 'REST'],
      },
      {
        'title': 'Project Two',
        'description':
            'Another featured project with a brief description and clear stack.',
        'tech': ['Flutter Web', 'Clean Architecture'],
      },
      {
        'title': 'Project Three',
        'description':
            'Describe how this project showcases your strengths or unique approach.',
        'tech': ['Dart', 'GraphQL'],
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Projects',
          subtitle: 'A selection of recent work and experiments.',
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: projects.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isMobile ? 1 : 1.3,
              ),
              itemBuilder: (context, index) {
                final p = projects[index];
                return ProjectCard(
                  title: p['title'] as String,
                  description: p['description'] as String,
                  techStack:
                      (p['tech'] as List<dynamic>).cast<String>(),
                  onGithubTap: () {},
                  onLiveDemoTap: () {},
                );
              },
            );
          },
        ),
      ],
    );
  }
}
