// lib/features/triage/domain/support_message.dart

import 'triage_enums.dart';

class SupportMessage {
  final String id;
  final String body;
  final String? customerName;
  final DateTime createdAt;

  final TriageCategory category;
  final TriagePriority priority;

  final bool isResolved;

  const SupportMessage({
    required this.id,
    required this.body,
    required this.createdAt,
    required this.category,
    required this.priority,
    this.customerName,
    this.isResolved = false,
  });

  SupportMessage copyWith({
    String? id,
    String? body,
    String? customerName,
    DateTime? createdAt,
    TriageCategory? category,
    TriagePriority? priority,
    bool? isResolved,
  }) {
    return SupportMessage(
      id: id ?? this.id,
      body: body ?? this.body,
      customerName: customerName ?? this.customerName,
      createdAt: createdAt ?? this.createdAt,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      isResolved: isResolved ?? this.isResolved,
    );
  }
}
