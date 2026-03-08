import 'package:flutter/material.dart';

import '../../widgets/page_card.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageCard(
      title: 'Αναφορές',
      child: Center(
        child: Text(
          'Εδώ θα μπουν αναφορές, φίλτρα και στατιστικά.',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}