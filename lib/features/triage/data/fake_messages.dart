import '../domain/support_message.dart';
import '../domain/triage_enums.dart';
import '../logic/triage_rules.dart';

class FakeMessages {
  static List<SupportMessage> load() {
    final rawMessages = [
      (
        id: 'MSG-001',
        customer: 'Priya Sharma',
        body:
            "Hi team, I noticed I was charged twice for my subscription this month. Could you please check and refund the extra charge?",
        date: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      (
        id: 'MSG-002',
        customer: 'James Walker',
        body:
            "The app keeps crashing whenever I try to upload a PDF. I’ve tried restarting but it still happens.",
        date: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      (
        id: 'MSG-003',
        customer: 'Emily Carter',
        body:
            "It would be great if you could add dark mode. I usually work at night and the bright screen is uncomfortable.",
        date: DateTime.now().subtract(const Duration(hours: 6)),
      ),
      (
        id: 'MSG-004',
        customer: 'Mohammed Ali',
        body:
            "My payment went through but my account is still showing the free plan. Can you fix this?",
        date: DateTime.now().subtract(const Duration(hours: 8)),
      ),
      (
        id: 'MSG-005',
        customer: 'Sofia Martinez',
        body:
            "I can’t log in to my account since this morning. It just says invalid credentials.",
        date: DateTime.now().subtract(const Duration(hours: 10)),
      ),
      (
        id: 'MSG-006',
        customer: 'Daniel Kim',
        body:
            "Would love to have an option to export reports as CSV. That would really help with our workflow.",
        date: DateTime.now().subtract(const Duration(hours: 12)),
      ),
      (
        id: 'MSG-007',
        customer: 'Olivia Brown',
        body:
            "The dashboard is stuck loading and never finishes. This is blocking my work.",
        date: DateTime.now().subtract(const Duration(hours: 14)),
      ),
      (
        id: 'MSG-008',
        customer: 'Arjun Patel',
        body:
            "I cancelled my subscription last week but still got charged. Please help resolve this.",
        date: DateTime.now().subtract(const Duration(hours: 16)),
      ),
      (
        id: 'MSG-009',
        customer: 'Noah Wilson',
        body: "How can I change my registered email address?",
        date: DateTime.now().subtract(const Duration(hours: 18)),
      ),
      (
        id: 'MSG-010',
        customer: 'Meera Nair',
        body:
            "There’s an error when saving changes in settings. It just says something went wrong.",
        date: DateTime.now().subtract(const Duration(hours: 20)),
      ),
      (
        id: 'MSG-011',
        customer: 'Lucas Garcia',
        body:
            "It would be helpful if you supported Slack notifications for updates.",
        date: DateTime.now().subtract(const Duration(hours: 22)),
      ),
      (
        id: 'MSG-012',
        customer: 'Fatima Hassan',
        body:
            "My invoice doesn’t include VAT details. I need it for accounting purposes.",
        date: DateTime.now().subtract(const Duration(hours: 24)),
      ),
      (
        id: 'MSG-013',
        customer: 'Benjamin Taylor',
        body:
            "I’m unable to access the reports page. It just shows a blank screen.",
        date: DateTime.now().subtract(const Duration(hours: 26)),
      ),
      (
        id: 'MSG-014',
        customer: 'Ava Johnson',
        body: "Can you add support for inviting multiple team members at once?",
        date: DateTime.now().subtract(const Duration(hours: 28)),
      ),
      (
        id: 'MSG-015',
        customer: 'Ravi Kumar',
        body: "The mobile version seems slow when loading dashboards.",
        date: DateTime.now().subtract(const Duration(hours: 30)),
      ),
      (
        id: 'MSG-016',
        customer: 'Grace Lee',
        body: "I was billed after cancelling my account. Please check this.",
        date: DateTime.now().subtract(const Duration(hours: 32)),
      ),
      (
        id: 'MSG-017',
        customer: 'Ethan Clark',
        body:
            "Uploading attachments fails on mobile data but works fine on Wi-Fi.",
        date: DateTime.now().subtract(const Duration(hours: 34)),
      ),
      (
        id: 'MSG-018',
        customer: 'Isabella Rossi',
        body: "Just wanted to say the product is really great and easy to use!",
        date: DateTime.now().subtract(const Duration(hours: 36)),
      ),
    ];

    return rawMessages.map((msg) {
      final category = TriageRules.classifyCategory(msg.body);
      final priority = TriageRules.classifyPriority(msg.body, category);

      return SupportMessage(
        id: msg.id,
        body: msg.body,
        customerName: msg.customer,
        createdAt: msg.date,
        category: category,
        priority: priority,
        isResolved: false,
      );
    }).toList();
  }
}
