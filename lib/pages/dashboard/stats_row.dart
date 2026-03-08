import 'package:flutter/material.dart';

import '../../widgets/stat_card.dart';

class StatsRow extends StatelessWidget {
  final int lowStockCount;

  const StatsRow({
    super.key,
    required this.lowStockCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: StatCard(
            title: 'Συνολικά Έσοδα',
            value: '€42,069',
            subtitle: '+12.4%',
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: StatCard(
            title: 'Έσοδα Ταμείου',
            value: '€20,619',
            subtitle: '+8.6%',
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: StatCard(
            title: 'Έσοδα E-shop',
            value: '€8,664',
            subtitle: '+4.2%',
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: StatCard(
            title: 'Παραγγελίες',
            value: '1,212',
            subtitle: '-2.0%',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: StatCard(
            title: 'Προς Αναπλήρωση',
            value: '$lowStockCount',
            subtitle: 'Χαμηλό stock',
            accentColor: const Color(0xFFFFB020),
          ),
        ),
      ],
    );
  }
}