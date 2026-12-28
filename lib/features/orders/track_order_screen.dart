import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';
import 'widgets/package_info_card.dart';
import 'widgets/tracking_info_card.dart';
import 'widgets/tracking_map_preview.dart';
import 'widgets/tracking_timeline.dart';

/// Package tracking page for one order (passed as the route argument).
class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments as Order;
    return PageScaffold(
      title: 'Track Package',
      // The status follows the clock, so rebuild every few seconds.
      body: PeriodicRebuild(
        builder: (context) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            const SectionTitle('Tracking Information', serif: true),
            const SizedBox(height: 16),
            TrackingInfoCard(order: order),
            const SizedBox(height: 24),
            const SectionTitle('Package Location Details', serif: true),
            const SizedBox(height: 4),
            Text('Tap for more info', style: AppText.caption(context)),
            const SizedBox(height: 16),
            TrackingMapPreview(order: order),
            const SizedBox(height: 24),
            const SectionTitle('Tracking History', serif: true),
            const SizedBox(height: 16),
            TrackingTimeline(events: order.timeline(DateTime.now())),
            const SizedBox(height: 24),
            const SectionTitle('Package Info', serif: true),
            const SizedBox(height: 16),
            PackageInfoCard(order: order),
          ],
        ),
      ),
    );
  }
}
