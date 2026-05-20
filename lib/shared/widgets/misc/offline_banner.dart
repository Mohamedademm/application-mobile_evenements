import 'package:flutter/material.dart';

class OfflineBanner extends StatelessWidget {
  final String lastSync;

  const OfflineBanner({super.key, required this.lastSync});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Row(
        children: [
          Icon(Icons.wifi_off_rounded, color: Colors.amber.shade900, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Mode hors-ligne - Derniere mise a jour : $lastSync',
              style: TextStyle(
                color: Colors.amber.shade900,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
