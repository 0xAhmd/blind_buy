import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:blind_buy/core/core.dart';

class OrderConfirmedScreen extends StatelessWidget {
  const OrderConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments as Order;
    final orderNumber = '#${order.number}';
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 131,
                height: 131,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 6),
                ),
                child: const Icon(Icons.check_rounded, size: 80, color: AppColors.primary),
              ),
              const SizedBox(height: 16),
              Text('Order Confirmed!', style: AppText.serif(34, weight: FontWeight.w600)),
              const SizedBox(height: 32),
              SurfaceCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order Number', style: AppText.caption(context)),
                          const SizedBox(height: 4),
                          Text(orderNumber, style: AppText.sans(16, weight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy_rounded),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: orderNumber));
                        showSnack(context, 'Order number copied');
                      },
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Continue Shopping',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.main, (_) => false),
              ),
              const SizedBox(height: 8),
              SecondaryButton(
                label: 'Track Parcel',
                onPressed: () => Navigator.pushNamed(context, Routes.trackOrder, arguments: order),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
