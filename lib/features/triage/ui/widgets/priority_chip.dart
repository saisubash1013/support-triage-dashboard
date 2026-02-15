import 'package:flutter/material.dart';

import '../../domain/triage_enums.dart';

class PriorityChip extends StatelessWidget {
  final TriagePriority priority;

  const PriorityChip({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = _colors(priority);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Text(
        priority.label,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }

  (Color bg, Color fg, Color border) _colors(TriagePriority p) {
    switch (p) {
      case TriagePriority.high:
        return (
          const Color(0xFFFFF1F2),
          const Color(0xFFB42318),
          const Color(0xFFFDA29B),
        );
      case TriagePriority.medium:
        return (
          const Color(0xFFFFFAEB),
          const Color(0xFFB54708),
          const Color(0xFFFEC84B),
        );
      case TriagePriority.low:
        return (
          const Color(0xFFECFDF3),
          const Color(0xFF027A48),
          const Color(0xFF6CE9A6),
        );
    }
  }
}
