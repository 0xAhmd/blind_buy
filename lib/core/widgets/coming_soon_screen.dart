import 'package:flutter/material.dart';

import 'page_scaffold.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// Temporary stand-in for screens that are not built yet.
/// Delete this file once every route in `app.dart` points to a real screen.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: title,
      body: Center(
        child: Text('Coming soon', style: AppText.sans(16, color: AppColors.textMuted)),
      ),
    );
  }
}
