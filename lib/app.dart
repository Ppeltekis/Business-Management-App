import 'package:flutter/material.dart';
import 'pages/dashboard/dashboard_shell.dart';

class BusinessDashboardApp extends StatelessWidget {
  const BusinessDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bodydrop',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF06070B),
        fontFamily: 'Roboto',
      ),
      home: const DashboardShell(),
    );
  }
}