import 'package:flutter/material.dart';

import '../../widgets/chart_card.dart';
import '../../widgets/right_panel.dart';
import 'stats_row.dart';

class DashboardHomePage extends StatelessWidget {
  final int lowStockCount;
  final VoidCallback onGoToStock;

  const DashboardHomePage({
    super.key,
    required this.lowStockCount,
    required this.onGoToStock,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StatsRow(lowStockCount: lowStockCount),
        const SizedBox(height: 18),
        Expanded(
          child: Row(
            children: [
              const Expanded(
                flex: 4,
                child: ChartCard(),
              ),
              const SizedBox(width: 18),
              SizedBox(
                width: 300,
                child: RightPanel(
                  lowStockCount: lowStockCount,
                  onGoToStock: onGoToStock,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}