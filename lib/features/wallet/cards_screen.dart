import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Manage saved payment cards: add, delete and choose the default.
class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Payment Methods',
      bottom: PrimaryButton(
        label: 'Add a new card',
        onPressed: () => Navigator.pushNamed(context, Routes.cardForm),
      ),
      body: ListenableBuilder(
        listenable: walletController,
        builder: (context, _) {
          final cards = walletController.cards;
          if (cards.isEmpty) {
            return Center(child: Text('No saved cards yet', style: AppText.sans(16, color: context.colors.textMuted)));
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            itemCount: cards.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) => _CardTile(card: cards[i]),
          );
        },
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  const _CardTile({required this.card});

  final SavedCard card;

  Future<void> _delete(BuildContext context) async {
    final ok = await confirm(context, title: 'Delete card?', message: card.title);
    if (ok) await walletController.deleteCard(card);
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.credit_card, color: AppColors.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(card.title, style: AppText.sans(14, weight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('${card.holder} · ${card.expiry}', style: AppText.caption(context)),
                  ],
                ),
              ),
              if (card.isDefault)
                Text('Default', style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 20,
            children: [
              if (!card.isDefault) TextAction('Set as default', onTap: () => walletController.setDefaultCard(card)),
              TextAction('Delete', color: AppColors.danger, onTap: () => _delete(context)),
            ],
          ),
        ],
      ),
    );
  }
}
