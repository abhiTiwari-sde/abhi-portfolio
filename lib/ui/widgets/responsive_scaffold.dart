import 'package:flutter/material.dart';
import '../../constants/app_breakpoints.dart';
import '../../constants/app_colors.dart';

class ResponsiveScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? drawer;

  const ResponsiveScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.drawer,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < AppBreakpoints.mobileMax;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: isMobile ? appBar : appBar,
      drawer: isMobile ? drawer : null,
      body: body,
    );
  }
}
