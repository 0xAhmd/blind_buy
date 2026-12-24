import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Checkout step 2: pick a saved card.
class CheckoutPaymentScreen extends StatefulWidget {
  const CheckoutPaymentScreen({super.key});

  @override
  State<CheckoutPaymentScreen> createState() => _CheckoutPaymentScreenState();
}

class _CheckoutPaymentScreenState extends State<CheckoutPaymentScreen> {
  int _card = shopController.cardIndex;

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Checkout',
      bottom: PrimaryButton(
        label: 'Continue to review',
        onPressed: () => Navigator.pushNamed(context, Routes.checkoutReview),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const CheckoutStepper(current: 1),
          const SizedBox(height: 24),
          const _CreditCard(),
          const SizedBox(height: 24),
          const SectionTitle('Saved Cards'),
          const SizedBox(height: 16),
          for (var i = 0; i < savedCards.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableCard(
                selected: _card == i,
                onTap: () => setState(() => shopController.cardIndex = _card = i),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(savedCards[i].title, style: AppText.sans(14, weight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(savedCards[i].expiry, style: AppText.caption),
                        ],
                      ),
                    ),
                    if (savedCards[i].isDefault)
                      Text('Default', style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          SurfaceCard(
            padding: const EdgeInsets.symmetric(vertical: 12),
            onTap: () => showSnack(context, 'Add a new card'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add, size: 20),
                const SizedBox(width: 8),
                Text('Add a New Card', style: AppText.sans(14, weight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CreditCard extends StatelessWidget {
  const _CreditCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 202,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFC8860A), Color(0xFF5C3D10)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.contactless_outlined, size: 32),
              Text('VISA', style: AppText.serif(26, weight: FontWeight.w700, style: FontStyle.italic)),
            ],
          ),
          Text('••••  ••••  ••••  2345', style: AppText.sans(20, weight: FontWeight.w500)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _field('CARD HOLDER', (authController.user?.name ?? 'Card holder').toUpperCase()),
              _field('EXPIRES', '09/27'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _field(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.sans(10, color: AppColors.textSecondary)),
        Text(value, style: AppText.sans(14, weight: FontWeight.w600)),
      ],
    );
  }
}
