import 'package:flutter/material.dart';

import '../../models/product_item.dart';
import '../../widgets/filter_chip_button.dart';
import '../../widgets/page_card.dart';

class StockManagementPage extends StatefulWidget {
  final List<ProductItem> products;

  const StockManagementPage({
    super.key,
    required this.products,
  });

  @override
  State<StockManagementPage> createState() => _StockManagementPageState();
}

class _StockManagementPageState extends State<StockManagementPage> {
  String selectedFilter = 'Όλα';

  List<ProductItem> get filteredProducts {
    if (selectedFilter == 'Όλα') return widget.products;
    return widget.products
        .where((product) => product.category == selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    const rowColor = Color(0xFF10141D);

    return PageCard(
      title: 'Διαχείριση Stock',
      topWidget: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0D14),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Αναζήτηση προϊόντος ή κωδικού...',
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: 0.45),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Colors.white70,
                ),
                filled: true,
                fillColor: rowColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              FilterChipButton(
                label: 'Όλα',
                selected: selectedFilter == 'Όλα',
                onTap: () => setState(() => selectedFilter = 'Όλα'),
              ),
              const SizedBox(width: 10),
              FilterChipButton(
                label: 'Γυναικείο',
                selected: selectedFilter == 'Γυναικείο',
                onTap: () => setState(() => selectedFilter = 'Γυναικείο'),
              ),
              const SizedBox(width: 10),
              FilterChipButton(
                label: 'Unisex',
                selected: selectedFilter == 'Unisex',
                onTap: () => setState(() => selectedFilter = 'Unisex'),
              ),
              const SizedBox(width: 10),
              FilterChipButton(
                label: 'Ανδρικό',
                selected: selectedFilter == 'Ανδρικό',
                onTap: () => setState(() => selectedFilter = 'Ανδρικό'),
              ),
            ],
          ),
        ],
      ),
      child: ListView.separated(
        itemCount: filteredProducts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          final isLowStock = product.stock <= 8;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: rowColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isLowStock
                    ? const Color(0xFFFF4D6D).withValues(alpha: 0.45)
                    : Colors.white.withValues(alpha: 0.04),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (isLowStock)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF4D6D)
                              .withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: const Color(0xFFFF4D6D),
                          ),
                        ),
                        child: const Text(
                          'Χαμηλό Stock',
                          style: TextStyle(
                            color: Color(0xFFFF8DA1),
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Κωδικός: ${product.code}',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 6),
                Text(
                  'Κατηγορία: ${product.category}',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 6),
                Text(
                  'Τιμή: €${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: isLowStock
                            ? const Color(0xFFFF4D6D)
                                .withValues(alpha: 0.16)
                            : const Color(0xFF22C55E)
                                .withValues(alpha: 0.16),
                        border: Border.all(
                          color: isLowStock
                              ? const Color(0xFFFF4D6D)
                              : const Color(0xFF22C55E),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 10,
                            color: isLowStock
                                ? const Color(0xFFFF4D6D)
                                : const Color(0xFF22C55E),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Stock: ${product.stock}',
                            style: TextStyle(
                              color: isLowStock
                                  ? const Color(0xFFFF8DA1)
                                  : const Color(0xFF86EFAC),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white.withValues(alpha: 0.05),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Text(
                    'Προμηθευτής: ${product.supplier}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}