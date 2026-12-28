import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// Add a new address, or edit one (pass the Address as the route argument).
class AddressFormScreen extends StatefulWidget {
  const AddressFormScreen({super.key});

  @override
  State<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends State<AddressFormScreen> {
  static const _labels = ['Home', 'Work', 'Other'];

  final _name = TextEditingController();
  final _line = TextEditingController();
  Address? _editing;
  String _label = 'Home';
  bool _makeDefault = false;
  bool _busy = false;
  bool _loaded = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final address = ModalRoute.of(context)!.settings.arguments as Address?;
    _editing = address;
    _name.text = address?.name ?? authController.user?.name ?? '';
    _line.text = address?.line ?? '';
    _label = address?.label ?? 'Home';
  }

  @override
  void dispose() {
    _name.dispose();
    _line.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final problem = validateName(_name.text) ?? validateAddressLine(_line.text);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await walletController.saveAddress(
        id: _editing?.id,
        name: _name.text,
        line: _line.text,
        label: _label,
        makeDefault: _makeDefault,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = 'Could not save the address. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // The first address is always the default, and a default cannot be un-set here.
    final canChooseDefault = walletController.addresses.isNotEmpty && !(_editing?.isDefault ?? false);
    return PageScaffold(
      title: _editing == null ? 'New Address' : 'Edit Address',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FormError(_error),
          PrimaryButton(label: _busy ? 'Saving...' : 'Save address', onPressed: _busy ? null : _save),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          AppTextField(controller: _name, label: 'Full name', hint: 'Name for the delivery'),
          const SizedBox(height: 16),
          AppTextField(
            controller: _line,
            label: 'Address',
            hint: 'Street, building, city, postal code',
            keyboardType: TextInputType.streetAddress,
          ),
          const SizedBox(height: 16),
          Text('Label', style: AppText.sans(14, weight: FontWeight.w500)),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final label in _labels)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _LabelChip(label: label, selected: _label == label, onTap: () => setState(() => _label = label)),
                ),
            ],
          ),
          if (canChooseDefault) ...[
            const SizedBox(height: 16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primary,
              title: Text('Set as default address', style: AppText.sans(14)),
              value: _makeDefault,
              onChanged: (value) => setState(() => _makeDefault = value),
            ),
          ],
        ],
      ),
    );
  }
}

class _LabelChip extends StatelessWidget {
  const _LabelChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? AppColors.primary : context.colors.outline),
        ),
        child: Text(label, style: AppText.sans(14, color: selected ? AppColors.primary : context.colors.textSecondary)),
      ),
    );
  }
}
