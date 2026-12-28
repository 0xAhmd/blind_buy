import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Manage saved addresses: add, edit, delete and choose the default.
class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Saved Addresses',
      bottom: PrimaryButton(
        label: 'Add a new address',
        onPressed: () => Navigator.pushNamed(context, Routes.addressForm),
      ),
      body: ListenableBuilder(
        listenable: walletController,
        builder: (context, _) {
          final addresses = walletController.addresses;
          if (addresses.isEmpty) {
            return Center(child: Text('No saved addresses yet', style: AppText.sans(16, color: context.colors.textMuted)));
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            itemCount: addresses.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) => _AddressCard(address: addresses[i]),
          );
        },
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.address});

  final Address address;

  Future<void> _delete(BuildContext context) async {
    final ok = await confirm(
      context,
      title: 'Delete address?',
      message: '${address.label} · ${address.line}',
    );
    if (ok) await walletController.deleteAddress(address);
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(address.name, style: AppText.sans(14, weight: FontWeight.w600))),
              if (address.isDefault) ...[
                Text('Default', style: AppText.sans(12, color: AppColors.primary, weight: FontWeight.w600)),
                const SizedBox(width: 8),
              ],
              StatusChip(address.label),
            ],
          ),
          const SizedBox(height: 4),
          Text(address.line, style: AppText.caption(context)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 20,
            children: [
              TextAction('Edit', onTap: () => Navigator.pushNamed(context, Routes.addressForm, arguments: address)),
              if (!address.isDefault)
                TextAction('Set as default', onTap: () => walletController.setDefaultAddress(address)),
              TextAction('Delete', color: AppColors.danger, onTap: () => _delete(context)),
            ],
          ),
        ],
      ),
    );
  }
}
