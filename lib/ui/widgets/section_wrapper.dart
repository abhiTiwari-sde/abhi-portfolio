import 'package:flutter/material.dart';
import '/constants/app_colors.dart';

class SectionWrapper extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Key? sectionKey;

  const SectionWrapper({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
    this.sectionKey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      width: double.infinity,
      color: backgroundColor ?? Colors.transparent,
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 56,
          ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: DecoratedBox(
            decoration: const BoxDecoration(
              // Subtle gradient/glassmorphism effect
              gradient: LinearGradient(
                colors: [
                  Color(0x11000000),
                  Color(0x22000000),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
