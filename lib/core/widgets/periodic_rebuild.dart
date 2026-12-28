import 'dart:async';

import 'package:flutter/material.dart';

/// Rebuilds its child every few seconds. Order status depends on the clock,
/// so Orders and Track Package use this to update while you watch.
class PeriodicRebuild extends StatefulWidget {
  const PeriodicRebuild({super.key, required this.builder, this.seconds = 5});

  final WidgetBuilder builder;
  final int seconds;

  @override
  State<PeriodicRebuild> createState() => _PeriodicRebuildState();
}

class _PeriodicRebuildState extends State<PeriodicRebuild> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: widget.seconds), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
