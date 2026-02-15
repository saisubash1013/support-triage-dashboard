import 'package:flutter/material.dart';

import '../../domain/triage_enums.dart';

class CategoryChip extends StatelessWidget {
  final TriageCategory category;

  const CategoryChip({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = _colors(category);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Text(
        category.label,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }

  (Color bg, Color fg, Color border) _colors(TriageCategory c) {
    switch (c) {
      case TriageCategory.bug:
        return (
          const Color(0xFFFFF1F2),
          const Color(0xFFB42318),
          const Color(0xFFFDA29B),
        );

      case TriageCategory.billing:
        return (
          const Color(0xFFF5F3FF),
          const Color(0xFF5925DC),
          const Color(0xFFD6BBFB),
        );

      case TriageCategory.featureRequest:
        return (
          const Color(0xFFEFF8FF),
          const Color(0xFF175CD3),
          const Color(0xFF84CAFF),
        );

      case TriageCategory.general:
        return (
          const Color(0xFFF2F4F7),
          const Color(0xFF344054),
          const Color(0xFFD0D5DD),
        );
    }
  }
}
