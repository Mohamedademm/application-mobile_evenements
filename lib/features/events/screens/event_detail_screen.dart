import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../shared/models/mock_models.dart';
import '../../../shared/widgets/badges/live_badge.dart';
import '../../../shared/widgets/badges/status_badge.dart';
import '../../../shared/widgets/cards/participant_card.dart';

class EventDetailScreen extends StatelessWidget {
  final String eventId;

  const EventDetailScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context) {
    final event = MockData.events.firstWhere(
      (item) => item.id == eventId,
      orElse: () => MockData.events.first,
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              expandedHeight: 250,
              pinned: true,
              title: Text(event.title,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              flexibleSpace: FlexibleSpaceBar(
                background: Hero(
                  tag: 'event-image-${event.id}',
                  child: CachedNetworkImage(
                    imageUrl: event.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                      highlightColor: Theme.of(context).colorScheme.surface,
                      child: Container(color: Colors.white),
                    ),
                    errorWidget: (context, url, error) => const Center(
                        child: Icon(Icons.image_not_supported_outlined)),
                  ),
                ),
              ),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'Participants'),
                  Tab(text: 'Presence'),
                  Tab(text: 'Stats'),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _ParticipantsTab(eventId: event.id),
              _PresenceTab(event: event),
              _StatsTab(event: event),
            ],
          ),
        ),
      ),
    );
  }
}

class _ParticipantsTab extends StatelessWidget {
  final String eventId;

  const _ParticipantsTab({required this.eventId});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: MockData.participants.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => AppParticipantCard(
        participant: MockData.participants[index],
      ),
    );
  }
}

class _PresenceTab extends StatelessWidget {
  final EventSummary event;

  const _PresenceTab({required this.event});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const AppLiveBadge(connected: true),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => context.go('/events/${event.id}/attendance'),
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Ouvrir live'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: const [
            _MetricTile(label: 'Dans la salle', value: '142'),
            _MetricTile(label: 'Total entrees', value: '186'),
            _MetricTile(label: 'Sorties', value: '44'),
            _MetricTile(label: 'Taux', value: '61%'),
          ],
        ),
      ],
    );
  }
}

class _StatsTab extends StatelessWidget {
  final EventSummary event;

  const _StatsTab({required this.event});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(event.description, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 14),
        StatusBadge(
            label: event.statusLabel, color: event.statusColor(context)),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(drawVerticalLine: false),
                  titlesData: const FlTitlesData(
                    topTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles:
                        AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  barGroups: List.generate(5, (index) {
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: [12, 22, 18, 31, 26][index].toDouble(),
                          color: primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 210,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 42,
                  sections: [
                    PieChartSectionData(
                      value: 73,
                      color: Colors.green.shade600,
                      title: '73%',
                      radius: 62,
                    ),
                    PieChartSectionData(
                      value: 27,
                      color: Colors.red.shade400,
                      title: '27%',
                      radius: 56,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _MetricTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: Theme.of(context).textTheme.displayMedium),
            const SizedBox(height: 4),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
