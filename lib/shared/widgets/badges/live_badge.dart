import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppLiveBadge extends StatelessWidget {
  final bool connected;

  const AppLiveBadge({super.key, required this.connected});

  @override
  Widget build(BuildContext context) {
    final color = connected ? Colors.green.shade600 : Colors.red.shade600;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .fade(begin: 0.35, end: 1, duration: 900.ms),
          const SizedBox(width: 8),
          Text(
            connected ? 'Connecte' : 'Deconnecte',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
