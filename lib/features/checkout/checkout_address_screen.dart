import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

const _deliveryOptions = [
  ('Standard Delivery', '3–5 business days', 'Free'),
  ('Express Delivery', 'Next business day', '+\$10'),
];

/// Checkout step 1: pick an address and a delivery option.
class CheckoutAddressScreen extends StatefulWidget {
  const CheckoutAddressScreen({super.key});

  @override
  State<CheckoutAddressScreen> createState() => _CheckoutAddressScreenState();
}

class _CheckoutAddressScreenState extends State<CheckoutAddressScreen> {
  int _address = 0;
  int _delivery = 0;

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Checkout',
      bottom: PrimaryButton(
        label: 'Continue to payment',
        onPressed: () => Navigator.pushNamed(context, Routes.checkoutPayment),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const CheckoutStepper(current: 0),
          const SizedBox(height: 24),
          const SectionTitle('Saved Addresses'),
          const SizedBox(height: 16),
          for (var i = 0; i < addresses.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableCard(
                selected: _address == i,
                onTap: () => setState(() => _address = i),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(addresses[i].name, style: AppText.sans(14, weight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(addresses[i].line, style: AppText.caption),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    StatusChip(addresses[i].label),
                  ],
                ),
              ),
            ),
          SurfaceCard(
            onTap: () => showSnack(context, 'Add a new address'),
            child: Row(
              children: [
                const SquareIconButton(icon: Icons.add),
                const SizedBox(width: 16),
                Text('Add a new address', style: AppText.sans(14, weight: FontWeight.w500)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('Delivery Options'),
          const SizedBox(height: 16),
          for (var i = 0; i < _deliveryOptions.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableCard(
                selected: _delivery == i,
                onTap: () => setState(() => _delivery = i),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_deliveryOptions[i].$1, style: AppText.sans(14, weight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(_deliveryOptions[i].$2, style: AppText.caption),
                        ],
                      ),
                    ),
                    Text(_deliveryOptions[i].$3, style: AppText.sans(14, color: AppColors.primary, weight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
