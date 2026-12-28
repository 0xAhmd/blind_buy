import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:blind_buy/core/core.dart';

/// Add a payment card. Only the brand and the last 4 digits are saved.
class CardFormScreen extends StatefulWidget {
  const CardFormScreen({super.key});

  @override
  State<CardFormScreen> createState() => _CardFormScreenState();
}

class _CardFormScreenState extends State<CardFormScreen> {
  late final _holder = TextEditingController(text: authController.user?.name ?? '');
  final _number = TextEditingController();
  final _expiry = TextEditingController();
  bool _makeDefault = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _holder.dispose();
    _number.dispose();
    _expiry.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final problem = validateHolder(_holder.text) ?? validateCardNumber(_number.text) ?? validateExpiry(_expiry.text);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    final expiry = parseExpiry(_expiry.text)!; // validated just above
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await walletController.addCard(
        holder: _holder.text,
        number: _number.text,
        expMonth: expiry.month,
        expYear: expiry.year,
        makeDefault: _makeDefault,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = 'Could not save the card. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'New Card',
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FormError(_error),
          PrimaryButton(label: _busy ? 'Saving...' : 'Save card', onPressed: _busy ? null : _save),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          AppTextField(controller: _holder, label: 'Name on card', hint: 'Card holder'),
          const SizedBox(height: 16),
          AppTextField(
            controller: _number,
            label: 'Card number',
            hint: '1234 5678 9012 3456',
            icon: Icons.credit_card,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')), LengthLimitingTextInputFormatter(23)],
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _expiry,
            label: 'Expiry date',
            hint: 'MM/YY',
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9/]')), LengthLimitingTextInputFormatter(5)],
          ),
          if (walletController.cards.isNotEmpty) ...[
            const SizedBox(height: 16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primary,
              title: Text('Set as default card', style: AppText.sans(14)),
              value: _makeDefault,
              onChanged: (value) => setState(() => _makeDefault = value),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            'Only the card brand and the last 4 digits are saved on this device. The full number is never stored.',
            style: AppText.caption(context),
          ),
        ],
      ),
    );
  }
}
