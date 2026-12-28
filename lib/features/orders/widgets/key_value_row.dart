import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// "Label ........ value" row.
class KeyValueRow extends StatelessWidget {
  const KeyValueRow(this.label, this.value, {super.key, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = AppText.sans(14, weight: bold ? FontWeight.w600 : FontWeight.w400);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: style),
          const SizedBox(width: 16),
          Expanded(child: Text(value, textAlign: TextAlign.right, style: bold ? style : AppText.caption(context))),
        ],
      ),
    );
  }
}
