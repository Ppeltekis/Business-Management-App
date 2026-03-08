import 'package:flutter/material.dart';

class PageCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? topWidget;

  const PageCard({
    super.key,
    required this.title,
    required this.child,
    this.topWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (topWidget != null) ...[
          topWidget!,
          const SizedBox(height: 18),
        ],
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0D14),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.06),
              ),
              boxShadow: [
                BoxShadow(
                  blurRadius: 25,
                  color: Colors.black.withValues(alpha: 0.28),
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(child: child),
              ],
            ),
          ),
        ),
      ],
    );
  }
}