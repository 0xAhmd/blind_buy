import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:blind_buy/core/core.dart';

// Sample answers for the project. Have them reviewed before the app is published.
const _faqs = [
  (
    'How does Blind Buy work?',
    'Browse fragrances by mood, notes and accords, add the ones you like to your cart, and check out. Every product page shows the note pyramid and accords so you can choose without smelling first.',
  ),
  (
    'How long does delivery take?',
    'Standard delivery takes 3 to 5 business days and is free. Express delivery costs 10 dollars and arrives the next business day.',
  ),
  (
    'Where can I track my order?',
    'Open Orders from the menu and tap Track Parcel on any order. The status moves from Placed to Confirmed, Shipped and Delivered.',
  ),
  (
    'Is my card information safe?',
    'The app only keeps the card brand and the last 4 digits on your device. The full number and the security code are never saved.',
  ),
  (
    'How do I change my address or card?',
    'Go to Settings, then Saved addresses or Payment Methods. You can add, edit, delete and choose a default there.',
  ),
  (
    'I forgot my password',
    'On the Sign In page tap Forgot Password and follow the steps. If you are signed in, use Change Password in Settings.',
  ),
  (
    'How do I delete my account?',
    'Open Settings, then Delete Account, and confirm with your password. Your profile and all saved data are removed from this device.',
  ),
];

const _supportEmail = 'support@blindbuy.app';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Help & FAQ',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          const SectionTitle('Frequently asked questions'),
          const SizedBox(height: 16),
          // The default expansion tile draws divider lines; hide them to match the cards.
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: Column(
              children: [
                for (final faq in _faqs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SurfaceCard(
                      padding: EdgeInsets.zero,
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        iconColor: AppColors.primary,
                        collapsedIconColor: AppColors.textSecondary,
                        title: Text(faq.$1, style: AppText.sans(14, weight: FontWeight.w600)),
                        children: [Text(faq.$2, style: AppText.sans(14, color: AppColors.textSecondary))],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const SectionTitle('Still need help?'),
          const SizedBox(height: 16),
          SurfaceCard(
            onTap: () async {
              await Clipboard.setData(const ClipboardData(text: _supportEmail));
              if (context.mounted) showSnack(context, 'Support email copied');
            },
            child: Row(
              children: [
                const SquareIconButton(icon: Icons.mail_outline),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Email support', style: AppText.sans(14, weight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(_supportEmail, style: AppText.caption),
                    ],
                  ),
                ),
                const Icon(Icons.copy, size: 18, color: AppColors.textSecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
