import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class TypingTextOnFocus extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration speed;
  final TextAlign textAlign;

  const TypingTextOnFocus({
    super.key,
    required this.text,
    required this.style,
    this.speed = const Duration(milliseconds: 70),
    this.textAlign = TextAlign.left,
  });

  @override
  State<TypingTextOnFocus> createState() => _TypingTextOnFocusState();
}

class _TypingTextOnFocusState extends State<TypingTextOnFocus> {
  bool _start = false;

  @override
  void initState() {
    super.initState();

    // Start immediately (hero section)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => _start = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_start) {
      return SizedBox(height: widget.style.fontSize! * 1.6);
    }

    return AnimatedTextKit(
      repeatForever: true,
      pause: const Duration(milliseconds: 800),
      animatedTexts: [
        TyperAnimatedText(
          widget.text,
          textStyle: widget.style,
          speed: widget.speed,
        ),
        FadeAnimatedText(widget.text, textStyle: widget.style),
      ],
    );
  }
}
