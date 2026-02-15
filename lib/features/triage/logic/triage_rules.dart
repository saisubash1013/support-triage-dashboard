import '../domain/triage_enums.dart';

class TriageRules {
  static TriageCategory classifyCategory(String body) {
    final text = body.toLowerCase();

    // Billing keywords
    if (_containsAny(text, [
      'invoice',
      'billing',
      'charged',
      'charge',
      'payment',
      'refund',
      'subscription',
      'receipt',
      'vat',
      'card',
    ])) {
      return TriageCategory.billing;
    }

    // Bug keywords
    if (_containsAny(text, [
      'crash',
      'bug',
      'error',
      'broken',
      'not working',
      'failed',
      'freeze',
      'stuck',
      'cant',
      "can't",
      'login',
      'upload',
    ])) {
      return TriageCategory.bug;
    }

    // Feature request keywords
    if (_containsAny(text, [
      'feature',
      'request',
      'can you add',
      'please add',
      'would love',
      'dark mode',
      'integration',
      'export',
      'improvement',
    ])) {
      return TriageCategory.featureRequest;
    }

    return TriageCategory.general;
  }

  static TriagePriority classifyPriority(String body, TriageCategory category) {
    final text = body.toLowerCase();

    // Explicit urgency signals
    if (_containsAny(text, [
      'urgent',
      'asap',
      'immediately',
      'blocked',
      'charged twice',
      'double charged',
      "can't login",
      'cant login',
      'payment failed',
    ])) {
      return TriagePriority.high;
    }

    // Category-based fallback
    switch (category) {
      case TriageCategory.bug:
        if (_containsAny(text, ['crash', 'freeze', 'stuck', 'unable'])) {
          return TriagePriority.high;
        }
        return TriagePriority.medium;

      case TriageCategory.billing:
        if (_containsAny(text, [
          'refund',
          'charged',
          'charge',
          'payment',
          'billed',
          'invoice',
          'overcharged',
          'double',
          'subscription',
          'cancel',
          'cancellation',
          'incorrect',
          'wrong amount',
        ])) {
          return TriagePriority.high;
        }
        return TriagePriority.medium;

      case TriageCategory.featureRequest:
        return TriagePriority.low;

      case TriageCategory.general:
        return TriagePriority.low;
    }
  }

  static bool _containsAny(String text, List<String> keywords) {
    return keywords.any((k) => text.contains(k));
  }
}
