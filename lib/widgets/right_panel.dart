import 'package:flutter/material.dart';

import 'action_button.dart';
import 'info_row.dart';

class RightPanel extends StatelessWidget {
  final int lowStockCount;
  final VoidCallback onGoToStock;

  const RightPanel({
    super.key,
    required this.lowStockCount,
    required this.onGoToStock,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0D14),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Business Summary',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            height: 180,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  Color(0xFFFF7A2F),
                  Color(0xFFC026D3),
                  Color(0xFF3B82F6),
                  Color(0xFFFF7A2F),
                ],
                stops: [0.2, 0.5, 0.8, 1],
              ),
            ),
            child: Center(
              child: Container(
                width: 118,
                height: 118,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF0A0D14),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '50%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Stock Health',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const InfoRow(label: 'Συνολικό Stock', value: '8,089'),
          const InfoRow(label: 'Παραγγελίες Σήμερα', value: '26'),
          InfoRow(label: 'Προς Αναπλήρωση', value: '$lowStockCount'),
          const InfoRow(label: 'Καθαρό Κέρδος', value: '14.28%'),
          const Spacer(),
          ActionButton(
            title: 'Προβολή Αναφορών',
            filled: false,
            onTap: () {},
          ),
          const SizedBox(height: 12),
          ActionButton(
            title: 'Διαχείριση Stock',
            filled: true,
            onTap: onGoToStock,
          ),
        ],
      ),
    );
  }
}