import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Checkout step 1: pick an address and a delivery option.
class CheckoutAddressScreen extends StatefulWidget {
  const CheckoutAddressScreen({super.key});

  @override
  State<CheckoutAddressScreen> createState() => _CheckoutAddressScreenState();
}

class _CheckoutAddressScreenState extends State<CheckoutAddressScreen> {
  int _delivery = shopController.deliveryIndex;

  @override
  Widget build(BuildContext context) {
    // Rebuilds when an address is added, edited or picked.
    return ListenableBuilder(
      listenable: walletController,
      builder: (context, _) {
        final addresses = walletController.addresses;
        final selected = walletController.selectedAddress;
        return PageScaffold(
          title: 'Checkout',
          bottom: PrimaryButton(
            label: 'Continue to payment',
            onPressed: selected == null ? null : () => Navigator.pushNamed(context, Routes.checkoutPayment),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              const CheckoutStepper(current: 0),
              const SizedBox(height: 24),
              const SectionTitle('Saved Addresses'),
              const SizedBox(height: 16),
              for (final address in addresses)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SelectableCard(
                    selected: selected?.id == address.id,
                    onTap: () => walletController.selectAddress(address),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(address.name, style: AppText.sans(14, weight: FontWeight.w600)),
                              const SizedBox(height: 4),
                              Text(address.line, style: AppText.caption(context)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        StatusChip(address.label),
                      ],
                    ),
                  ),
                ),
              SurfaceCard(
                onTap: () => Navigator.pushNamed(context, Routes.addressForm),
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
              for (var i = 0; i < deliveryOptions.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SelectableCard(
                    selected: _delivery == i,
                    onTap: () => setState(() => shopController.deliveryIndex = _delivery = i),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(deliveryOptions[i].title, style: AppText.sans(14, weight: FontWeight.w600)),
                              const SizedBox(height: 4),
                              Text(deliveryOptions[i].subtitle, style: AppText.caption(context)),
                            ],
                          ),
                        ),
                        Text(
                          deliveryOptions[i].priceLabel,
                          style: AppText.sans(14, color: AppColors.primary, weight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
