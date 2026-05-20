import 'package:flutter/material.dart';

import '../../../shared/models/mock_models.dart';
import '../../../shared/widgets/badges/live_badge.dart';

class AttendanceScreen extends StatefulWidget {
  final String eventId;

  const AttendanceScreen({super.key, required this.eventId});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<dynamic> _scans = List.from(MockData.scans);
  int _entries = 186;

  void _simulateScan() async {
    // Affiche un mockup de scanner
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code_scanner_rounded, size: 64, color: Colors.blue),
            SizedBox(height: 16),
            Text('Simulation du scan en cours...'),
            SizedBox(height: 16),
            LinearProgressIndicator(),
          ],
        ),
      ),
    );

    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    Navigator.of(context).pop(); // Ferme le dialogue

    // Ajoute un nouveau scan
    final newScan = AttendanceScan(
      participantName: 'Nouveau Participant',
      action: 'Entree',
      time: 'A l\'instant',
    );

    setState(() {
      _entries++;
      _scans.insert(0, newScan);
    });
    _listKey.currentState?.insertItem(0);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Scan valide : Entrée autorisée !'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presence live'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Center(child: AppLiveBadge(connected: true)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _simulateScan,
        icon: const Icon(Icons.qr_code_scanner_rounded),
        label: const Text('Scanner QR'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.25,
            children: [
              const _CounterCard(
                  label: 'Dans la salle', value: 143, icon: Icons.meeting_room),
              _CounterCard(
                  label: 'Entrees', value: _entries, icon: Icons.login_rounded),
              const _CounterCard(
                  label: 'Sorties', value: 44, icon: Icons.logout_rounded),
              const _CounterCard(
                  label: 'Taux',
                  value: 62,
                  suffix: '%',
                  icon: Icons.percent_rounded),
            ],
          ),
          const SizedBox(height: 20),
          Text('Derniers scans', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          SizedBox(
            height: 320,
            child: AnimatedList(
              key: _listKey,
              initialItemCount: _scans.length,
              itemBuilder: (context, index, animation) {
                final scan = _scans[index];
                return SizeTransition(
                  sizeFactor: animation,
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.12),
                        child: Icon(
                          scan.action == 'Entree'
                              ? Icons.login_rounded
                              : Icons.logout_rounded,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      title: Text(scan.participantName),
                      subtitle: Text(scan.action),
                      trailing: Text(scan.time),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CounterCard extends StatelessWidget {
  final String label;
  final int value;
  final String suffix;
  final IconData icon;

  const _CounterCard({
    required this.label,
    required this.value,
    required this.icon,
    this.suffix = '',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.toDouble()),
              duration: const Duration(milliseconds: 800),
              builder: (context, animatedValue, child) => Text(
                '${animatedValue.round()}$suffix',
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
