// lib/features/triage/domain/triage_enums.dart

enum TriageCategory { bug, billing, featureRequest, general }

enum TriagePriority { low, medium, high }

extension TriageCategoryExtension on TriageCategory {
  String get label {
    switch (this) {
      case TriageCategory.bug:
        return 'Bug';
      case TriageCategory.billing:
        return 'Billing';
      case TriageCategory.featureRequest:
        return 'Feature Request';
      case TriageCategory.general:
        return 'General';
    }
  }
}

extension TriagePriorityExtension on TriagePriority {
  String get label {
    switch (this) {
      case TriagePriority.low:
        return 'Low';
      case TriagePriority.medium:
        return 'Medium';
      case TriagePriority.high:
        return 'High';
    }
  }
}
