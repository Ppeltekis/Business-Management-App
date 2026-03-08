import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final String title;
  final bool filled;
  final VoidCallback onTap;

  const ActionButton({
    super.key,
    required this.title,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: filled
              ? const LinearGradient(
                  colors: [
                    Color(0xFFFF7A2F),
                    Color(0xFFFF4D6D),
                  ],
                )
              : null,
          border: filled
              ? null
              : Border.all(color: Colors.white.withValues(alpha: 0.12)),
          color: filled ? null : Colors.white.withValues(alpha: 0.03),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}