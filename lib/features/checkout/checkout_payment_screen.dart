import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Checkout step 2: pick a saved card.
class CheckoutPaymentScreen extends StatelessWidget {
  const CheckoutPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds when a card is added or picked.
    return ListenableBuilder(
      listenable: walletController,
      builder: (context, _) {
        final cards = walletController.cards;
        final selected = walletController.selectedCard;
        return PageScaffold(
          title: 'Checkout',
          bottom: PrimaryButton(
            label: 'Continue to review',
            onPressed: selected == null ? null : () => Navigator.pushNamed(context, Routes.checkoutReview),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              const CheckoutStepper(current: 1),
              const SizedBox(height: 24),
              _CreditCard(card: selected),
              const SizedBox(height: 24),
              const SectionTitle('Saved Cards'),
              const SizedBox(height: 16),
              for (final card in cards)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SelectableCard(
                    selected: selected?.id == card.id,
                    onTap: () => walletController.selectCard(card),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(card.title, style: AppText.sans(14, weight: FontWeight.w600)),
                              const SizedBox(height: 4),
                              Text(card.expiry, style: AppText.caption(context)),
                            ],
                          ),
                        ),
                        if (card.isDefault)
                          Text('Default', style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(vertical: 12),
                onTap: () => Navigator.pushNamed(context, Routes.cardForm),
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
      },
    );
  }
}

/// The gold card picture. Shows the selected card, or hints to add one.
class _CreditCard extends StatelessWidget {
  const _CreditCard({required this.card});

  final SavedCard? card;

  @override
  Widget build(BuildContext context) {
    final card = this.card;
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
      child: card == null
          ? Center(child: Text('Add a card to pay', style: AppText.sans(16, color: Colors.white, weight: FontWeight.w500)))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.contactless_outlined, size: 32, color: Colors.white),
                    Text(
                      card.brand.toUpperCase(),
                      style: AppText.serif(24, color: Colors.white, weight: FontWeight.w700, style: FontStyle.italic),
                    ),
                  ],
                ),
                Text(card.maskedNumber, style: AppText.sans(20, color: Colors.white, weight: FontWeight.w500)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _field('CARD HOLDER', card.holder.toUpperCase()),
                    _field('EXPIRES', card.expiryShort),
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
        Text(label, style: AppText.sans(10, color: Colors.white70)),
        Text(value, style: AppText.sans(14, color: Colors.white, weight: FontWeight.w600)),
      ],
    );
  }
}
