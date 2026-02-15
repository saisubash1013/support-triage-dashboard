import 'package:flutter/material.dart';

import '../data/fake_messages.dart';
import '../domain/support_message.dart';
import '../domain/triage_enums.dart';

class TriageController extends ChangeNotifier {
  final List<SupportMessage> _allMessages = FakeMessages.load();

  TriageCategory? selectedCategory;
  TriagePriority? selectedPriority;

  bool hideResolved = false;

  String searchQuery = '';

  List<SupportMessage> get messages {
    final filtered = _allMessages.where((message) {
      if (hideResolved && message.isResolved) {
        return false;
      }

      // Category filter
      if (selectedCategory != null && message.category != selectedCategory) {
        return false;
      }

      // Priority filter
      if (selectedPriority != null && message.priority != selectedPriority) {
        return false;
      }

      // Search filter
      final q = searchQuery.trim().toLowerCase();
      if (q.isNotEmpty) {
        final bodyMatch = message.body.toLowerCase().contains(q);
        final nameMatch = (message.customerName ?? '').toLowerCase().contains(
          q,
        );

        if (!bodyMatch && !nameMatch) return false;
      }

      return true;
    }).toList();

    // Sort
    filtered.sort((a, b) {
      final priorityCompare = _priorityRank(
        b.priority,
      ).compareTo(_priorityRank(a.priority));

      if (priorityCompare != 0) return priorityCompare;

      return b.createdAt.compareTo(a.createdAt);
    });

    return filtered;
  }

  void clearFilters() {
    selectedCategory = null;
    selectedPriority = null;
    hideResolved = false;
    searchQuery = '';
    notifyListeners();
  }

  // Mark message as resolved/unresolved
  void toggleResolved(String messageId) {
    final index = _allMessages.indexWhere((m) => m.id == messageId);
    if (index == -1) return;

    final message = _allMessages[index];

    _allMessages[index] = message.copyWith(isResolved: !message.isResolved);

    notifyListeners();
  }

  // category filter
  void setCategory(TriageCategory? category) {
    selectedCategory = category;
    notifyListeners();
  }

  // priority filter
  void setPriority(TriagePriority? priority) {
    selectedPriority = priority;
    notifyListeners();
  }

  // Toggle filter
  void toggleHideResolved(bool value) {
    hideResolved = value;
    notifyListeners();
  }

  // Set search query
  void setSearchQuery(String value) {
    searchQuery = value;
    notifyListeners();
  }

  // Summary counts

  int get totalCount => _allMessages.length;

  int countByCategory(TriageCategory category) {
    return _allMessages.where((m) => m.category == category).length;
  }

  int countByPriority(TriagePriority priority) {
    return _allMessages.where((m) => m.priority == priority).length;
  }

  int get visibleCount => messages.length;

  int visibleCountByCategory(TriageCategory category) {
    return messages.where((m) => m.category == category).length;
  }

  int visibleCountByPriority(TriagePriority priority) {
    return messages.where((m) => m.priority == priority).length;
  }

  int _priorityRank(TriagePriority p) {
    switch (p) {
      case TriagePriority.low:
        return 1;
      case TriagePriority.medium:
        return 2;
      case TriagePriority.high:
        return 3;
    }
  }
}
