import 'package:flutter/material.dart';

class MiniFilter extends StatelessWidget {
  final String label;
  final bool active;

  const MiniFilter({
    super.key,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: active
            ? const LinearGradient(
                colors: [
                  Color(0xFFFF7A2F),
                  Color(0xFFFF4D6D),
                ],
              )
            : null,
        color: active ? null : Colors.white.withValues(alpha: 0.04),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : Colors.white54,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}