import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/mock_models.dart';
import '../badges/status_badge.dart';

class AppParticipantCard extends StatelessWidget {
  final ParticipantSummary participant;

  const AppParticipantCard({super.key, required this.participant});

  @override
  Widget build(BuildContext context) {
    final color = switch (participant.status) {
      ParticipantStatus.present => Colors.green.shade700,
      ParticipantStatus.absent => Colors.red.shade700,
      ParticipantStatus.notScanned => Colors.blueGrey,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.14),
              child: Text(
                participant.name
                    .split(' ')
                    .take(2)
                    .map((part) => part[0])
                    .join(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(participant.name,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 3),
                  Text(participant.email,
                      style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      StatusBadge(label: participant.statusLabel, color: color),
                      StatusBadge(
                        label: 'Inscrit ${participant.registeredAt}',
                        color: Theme.of(context).colorScheme.primary,
                        icon: Icons.calendar_today_outlined,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Appeler',
              onPressed: () => launchUrl(Uri.parse('tel:${participant.phone}')),
              icon: const Icon(Icons.call_outlined),
            ),
            IconButton(
              tooltip: 'Email',
              onPressed: () =>
                  launchUrl(Uri.parse('mailto:${participant.email}')),
              icon: const Icon(Icons.mail_outline),
            ),
          ],
        ),
      ),
    );
  }
}
