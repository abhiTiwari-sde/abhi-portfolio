import 'package:flutter/material.dart';
import '../widgets/section_title.dart';
import '../widgets/experience_tile.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final experiences = [
      {
        'role': 'Senior Flutter Developer',
        'company': 'Company Name',
        'duration': '2022 – Present',
        'description':
            'Brief description of responsibilities and key achievements at this role.',
      },
      {
        'role': 'Mobile Developer',
        'company': 'Previous Company',
        'duration': '2019 – 2022',
        'description':
            'Highlight notable projects and the impact you had on teams and products.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Experience',
          subtitle: 'Roles, responsibilities, and growth over time.',
        ),
        const SizedBox(height: 24),
        Column(
          children: experiences
              .map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: ExperienceTile(
                    role: e['role'] as String,
                    company: e['company'] as String,
                    duration: e['duration'] as String,
                    description: e['description'] as String,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
