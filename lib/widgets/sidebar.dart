import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTap;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      Icons.grid_view_rounded,
      Icons.shopping_bag_outlined,
      Icons.inventory_2_outlined,
      Icons.bar_chart_rounded,
      Icons.groups_2_outlined,
      Icons.local_shipping_outlined,
      Icons.settings_outlined,
    ];

    return Container(
      width: 82,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0D14),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        boxShadow: [
          BoxShadow(
            blurRadius: 30,
            color: Colors.black.withValues(alpha: 0.35),
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 18),
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFFF6B2C),
                width: 2,
              ),
            ),
          ),
          const SizedBox(height: 30),
          ...List.generate(items.length, (index) {
            final selected = selectedIndex == index;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => onItemTap(index),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: selected
                        ? const LinearGradient(
                            colors: [
                              Color(0xFFFF7A2F),
                              Color(0xFFFF4D6D),
                            ],
                          )
                        : null,
                  ),
                  child: Icon(
                    items[index],
                    color: selected ? Colors.white : Colors.white54,
                    size: 22,
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          Container(
            width: 48,
            height: 48,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.logout_rounded,
              color: Colors.white54,
            ),
          ),
        ],
      ),
    );
  }
}