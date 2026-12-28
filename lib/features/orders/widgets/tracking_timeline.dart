import 'package:flutter/material.dart';

import 'package:blind_buy/core/core.dart';

/// The tracking history, newest event first.
class TrackingTimeline extends StatelessWidget {
  const TrackingTimeline({super.key, required this.events});

  final List<TrackingEvent> events;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < events.length; i++)
          _TimelineRow(event: events[i], isFirst: i == 0, isLast: i == events.length - 1),
      ],
    );
  }
}

/// One event of the timeline: a dot, a line and the event text.
class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.event, required this.isFirst, required this.isLast});

  final TrackingEvent event;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 14,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFirst ? AppColors.primary : context.colors.textMuted,
                  ),
                ),
                if (!isLast) Expanded(child: Container(width: 1, color: context.colors.divider)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title, style: AppText.sans(14, weight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(event.place, style: AppText.caption(context)),
                  Text(event.time, style: AppText.caption(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
