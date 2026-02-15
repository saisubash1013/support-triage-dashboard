import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final bool isResolved;

  const StatusChip({super.key, required this.isResolved});

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border, label) = _colors(isResolved);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }

  (Color bg, Color fg, Color border, String label) _colors(bool resolved) {
    if (resolved) {
      return (
        const Color(0xFFECFDF3),
        const Color(0xFF027A48),
        const Color(0xFF6CE9A6),
        'Resolved',
      );
    }
    return (
      const Color(0xFFF2F4F7),
      const Color(0xFF344054),
      const Color(0xFFD0D5DD),
      'Open',
    );
  }
}

class ResolveActionButton extends StatelessWidget {
  final bool isResolved;
  final VoidCallback onPressed;

  const ResolveActionButton({
    super.key,
    required this.isResolved,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(isResolved ? 'Reopen' : 'Resolve'),
    );
  }
}
