import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'titles.dart';

/// Standard sub-page: back arrow + serif title (+ optional trailing), a body, and an
/// optional pinned [bottom] widget (usually a button).
class PageScaffold extends StatelessWidget {
  const PageScaffold({
    super.key,
    required this.title,
    required this.body,
    this.accent,
    this.trailing,
    this.bottom,
    this.showBack = true,
    this.onBack,
  });

  final String title;
  final String? accent;
  final Widget? trailing;
  final Widget body;
  final Widget? bottom;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            PageHeader(
              title: title,
              accent: accent,
              trailing: trailing,
              showBack: showBack,
              onBack: onBack,
            ),
            Expanded(child: body),
            if (bottom != null)
              Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 16), child: bottom),
          ],
        ),
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.title,
    this.accent,
    this.trailing,
    this.showBack = true,
    this.onBack,
  });

  final String title;
  final String? accent;
  final Widget? trailing;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          if (showBack) ...[
            GestureDetector(
              onTap: onBack ?? () => Navigator.maybePop(context),
              child: const Icon(Icons.arrow_back, size: 24),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: accent == null
                ? Text(title, style: AppText.pageTitle)
                : TwoToneTitle(title, accent: accent!),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Text action in a header, e.g. "Filter", "Clear all".
class HeaderAction extends StatelessWidget {
  const HeaderAction(this.label, {super.key, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(label, style: AppText.sans(14, color: AppColors.primary, weight: FontWeight.w500)),
    );
  }
}
