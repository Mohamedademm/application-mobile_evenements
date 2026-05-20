import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

import '../../models/mock_models.dart';
import '../badges/status_badge.dart';

class AppEventCard extends StatelessWidget {
  final EventSummary event;
  final bool horizontal;

  const AppEventCard({
    super.key,
    required this.event,
    this.horizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('dd MMM - HH:mm', 'fr').format(event.startsAt);
    final fillColor = event.fillRate >= 0.95
        ? Colors.red.shade700
        : event.fillRate >= 0.8
            ? Colors.orange.shade700
            : Colors.green.shade700;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go('/events/${event.id}'),
        child: SizedBox(
          width: horizontal ? 310 : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'event-image-${event.id}',
                child: AspectRatio(
                  aspectRatio: horizontal ? 16 / 9 : 18 / 9,
                  child: CachedNetworkImage(
                    imageUrl: event.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                      highlightColor: Theme.of(context).colorScheme.surface,
                      child: Container(
                        color: Colors.white,
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.image_not_supported_outlined),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            event.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusBadge(
                          label: event.statusLabel,
                          color: event.statusColor(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _MetaLine(icon: Icons.place_outlined, text: event.location),
                    const SizedBox(height: 4),
                    _MetaLine(icon: Icons.schedule_rounded, text: date),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          '${event.registered} / ${event.capacity} inscrits',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const Spacer(),
                        Text(
                          '${(event.fillRate * 100).round()}%',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        minHeight: 7,
                        value: event.fillRate.clamp(0, 1),
                        color: fillColor,
                        backgroundColor: Theme.of(context)
                            .dividerColor
                            .withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaLine({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon,
            size: 15, color: Theme.of(context).colorScheme.onSurfaceVariant),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
