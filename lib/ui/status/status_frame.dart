import 'package:flutter/material.dart';

import '../shared/fantasy_panel.dart';

class StatusFrame extends StatelessWidget {
  final Widget child;
  final bool compact;

  const StatusFrame({
    super.key,
    required this.child,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return FantasyPanel(
      padding: EdgeInsets.all(compact ? 8 : 14),
      borderWidth: compact ? 1.5 : 2,
      child: child,
    );
  }
}
