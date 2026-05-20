import 'package:flutter/material.dart';

import '../../../shared/models/mock_models.dart';
import '../../../shared/widgets/cards/participant_card.dart';
import '../../../shared/widgets/states/empty_state.dart';

class ParticipantsScreen extends StatefulWidget {
  final String eventId;

  const ParticipantsScreen({super.key, required this.eventId});

  @override
  State<ParticipantsScreen> createState() => _ParticipantsScreenState();
}

class _ParticipantsScreenState extends State<ParticipantsScreen> {
  ParticipantStatus? _status;
  String _query = '';

  List<ParticipantSummary> get _participants {
    return MockData.participants.where((participant) {
      final matchesStatus = _status == null || participant.status == _status;
      final q = _query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          participant.name.toLowerCase().contains(q) ||
          participant.email.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final participants = _participants;

    return Scaffold(
      appBar: AppBar(title: const Text('Participants')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search_rounded),
                hintText: 'Nom ou email',
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: [
                _FilterChip(
                  label: 'Tous',
                  selected: _status == null,
                  onTap: () => setState(() => _status = null),
                ),
                _FilterChip(
                  label: 'Presents',
                  selected: _status == ParticipantStatus.present,
                  onTap: () =>
                      setState(() => _status = ParticipantStatus.present),
                ),
                _FilterChip(
                  label: 'Absents',
                  selected: _status == ParticipantStatus.absent,
                  onTap: () =>
                      setState(() => _status = ParticipantStatus.absent),
                ),
                _FilterChip(
                  label: 'Non scanne',
                  selected: _status == ParticipantStatus.notScanned,
                  onTap: () =>
                      setState(() => _status = ParticipantStatus.notScanned),
                ),
              ],
            ),
          ),
          Expanded(
            child: participants.isEmpty
                ? const EmptyState(
                    title: 'Aucun participant',
                    message: 'Aucun inscrit ne correspond a ce filtre.',
                    icon: Icons.person_search_rounded,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: participants.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => AppParticipantCard(
                      participant: participants[index],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
