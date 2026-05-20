import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/models/mock_models.dart';
import '../../../shared/widgets/cards/event_card.dart';
import '../../../shared/widgets/states/empty_state.dart';

class EventsListScreen extends StatefulWidget {
  const EventsListScreen({super.key});

  @override
  State<EventsListScreen> createState() => _EventsListScreenState();
}

class _EventsListScreenState extends State<EventsListScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<EventSummary> get _filteredEvents {
    final tab = _tabController.index;
    final status = switch (tab) {
      1 => EventStatus.upcoming,
      2 => EventStatus.live,
      3 => EventStatus.past,
      4 => EventStatus.draft,
      _ => null,
    };

    return MockData.events.where((event) {
      final matchesStatus = status == null || event.status == status;
      final matchesQuery = _query.isEmpty ||
          event.title.toLowerCase().contains(_query.toLowerCase());
      return matchesStatus && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final events = _filteredEvents;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Evenements'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Tous'),
            Tab(text: 'A venir'),
            Tab(text: 'En cours'),
            Tab(text: 'Passes'),
            Tab(text: 'Brouillons'),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                hintText: 'Rechercher un evenement',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: events.isEmpty
                ? const EmptyState(
                    title: 'Aucun evenement',
                    message: 'Essayez un autre filtre ou une autre recherche.',
                    icon: Icons.event_busy_outlined,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 80), // Padding extra for FAB
                    itemCount: events.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) =>
                        AppEventCard(event: events[index]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/events/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
