import 'package:flutter/material.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_chip.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = <Map<String, dynamic>>[
      {'label': 'Flutter', 'progress': 0.9},
      {'label': 'Dart', 'progress': 0.85},
      {'label': 'Firebase', 'progress': 0.75},
      {'label': 'REST APIs', 'progress': 0.8},
      {'label': 'UI/UX Design', 'progress': 0.8},
      {'label': 'Clean Architecture', 'progress': 0.9},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Skills',
          subtitle: 'Technologies and tools used to build reliable products.',
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: skills
              .map(
                (s) => SkillChip(
                  label: s['label'] as String,
                  progress: s['progress'] as double,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
