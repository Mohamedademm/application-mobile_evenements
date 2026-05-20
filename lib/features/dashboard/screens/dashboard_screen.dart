import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/connectivity_provider.dart';
import '../../../core/storage/cache_service.dart';
import '../../../shared/models/mock_models.dart';
import '../../../shared/widgets/cards/event_card.dart';
import '../../../shared/widgets/cards/stat_card.dart';
import '../../../shared/widgets/charts/line_chart_widget.dart';
import '../../../shared/widgets/misc/offline_banner.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool _showOfflineBanner = false;

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    await CacheService.markDashboardSynced();
    if (mounted) {
      setState(() => _showOfflineBanner = !_showOfflineBanner);
    }
  }

  @override
  Widget build(BuildContext context) {
    final events = MockData.events;
    final liveEvents =
        events.where((event) => event.status == EventStatus.live).toList();
    final upcomingEvents =
        events.where((event) => event.status == EventStatus.upcoming).toList();
    final isOffline = ref.watch(isOfflineProvider).valueOrNull ?? false;
    final lastSync = CacheService.lastDashboardSync;
    final lastSyncLabel = lastSync == null
        ? 'cache initial'
        : '${lastSync.hour.toString().padLeft(2, '0')}:${lastSync.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(child: Text('MB')),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Text(
              'Bonjour, Mohamed',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Vue temps reel de votre plateforme',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (_showOfflineBanner || isOffline) ...[
              const SizedBox(height: 14),
              OfflineBanner(lastSync: lastSyncLabel),
            ],
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 700 ? 4 : 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.08,
              children: [
                AppStatCard(
                  label: 'Inscrits',
                  value: 2847,
                  helper: '+12% ce mois',
                  icon: Icons.groups_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                AppStatCard(
                  label: 'Presents ce mois',
                  value: 1203,
                  helper: 'Check-ins valides',
                  icon: Icons.check_circle_rounded,
                  color: Colors.green.shade700,
                ),
                AppStatCard(
                  label: 'Taux presence',
                  value: 73.4,
                  suffix: '%',
                  helper: 'Moyenne globale',
                  icon: Icons.trending_up_rounded,
                  color: Colors.teal.shade700,
                ),
                AppStatCard(
                  label: 'A venir',
                  value: 8,
                  helper: 'Prochain dans 3j',
                  icon: Icons.event_available_rounded,
                  color: Colors.orange.shade700,
                ),
              ].animate(interval: 80.ms).fadeIn().slideY(begin: 0.08),
            ),
            const SizedBox(height: 18),
            const AppLineChart(),
            if (liveEvents.isNotEmpty) ...[
              const SizedBox(height: 20),
              const _SectionHeader(
                  title: 'Evenements en cours', action: 'Live'),
              const SizedBox(height: 10),
              SizedBox(
                height: 330,
                child: PageView.builder(
                  controller: PageController(viewportFraction: 0.88),
                  itemCount: liveEvents.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: AppEventCard(
                        event: liveEvents[index], horizontal: true),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            _SectionHeader(
                title: 'Prochains evenements',
                action: '${upcomingEvents.length}'),
            const SizedBox(height: 10),
            ...upcomingEvents.map(
              (event) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: AppEventCard(event: event),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;

  const _SectionHeader({required this.title, required this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const Spacer(),
        Text(
          action,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ],
    );
  }
}
