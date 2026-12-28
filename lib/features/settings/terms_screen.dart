import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// One numbered section of the terms.
class _TermsSection {
  const _TermsSection({required this.title, required this.text});

  final String title;
  final String text;
}

// Sample text for the project. Have it reviewed before the app is published.
const _sections = [
  _TermsSection(
    title: 'Using Blind Buy',
    text: 'Blind Buy helps you discover and buy fragrances. You need an account to save a cart, a wishlist and orders. Please keep your password private and give accurate details.',
  ),
  _TermsSection(
    title: 'Orders and payment',
    text: 'An order is created when you tap Place Order. Prices are shown in US dollars and include the promo discount and VAT shown in your order summary. Delivery cost depends on the delivery option you choose.',
  ),
  _TermsSection(
    title: 'Delivery',
    text: 'Standard delivery takes 3 to 5 business days and express delivery takes the next business day. You can follow every order on the Track Package page.',
  ),
  _TermsSection(
    title: 'Your data',
    text: 'Your account and orders are stored on your device. Only the last 4 digits of a card are saved, never the full number or the security code. You can clear your data or delete your account at any time in Privacy.',
  ),
  _TermsSection(
    title: 'Changes to these terms',
    text: 'We may update these terms as the app grows. When we do, the new version will appear on this page.',
  ),
];

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Terms of Service',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          for (var i = 0; i < _sections.length; i++) ...[
            Text('${i + 1}. ${_sections[i].title}', style: AppText.serif(22, weight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(_sections[i].text, style: AppText.sans(14, color: context.colors.textSecondary)),
            const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }
}
