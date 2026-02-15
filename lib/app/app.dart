import 'package:flutter/material.dart';

import '../features/triage/logic/triage_controller.dart';
import '../features/triage/ui/triage_dashboard_page.dart';

class App extends StatelessWidget {
  App({super.key});

  final TriageController controller = TriageController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Support Triage Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: TriageDashboardPage(controller: controller),
    );
  }
}
