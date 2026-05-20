import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // AuthState est un AsyncValue<bool> pour l'instant
    final auth = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        actions: [
          IconButton(
            tooltip: 'Parametres',
            onPressed: () => context.go('/profile/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(radius: 42, child: Text('MB')),
                  const SizedBox(height: 14),
                  Text(
                    'Administrateur',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'admin@events.tn',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 10),
                  const Chip(label: Text('Administrateur principal')),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () => context.go('/profile/edit'),
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Modifier le profil'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const _ProfileMetric(label: 'Evenements geres', value: '24'),
          const _ProfileMetric(
              label: 'Participants enregistres', value: '2 847'),
          const _ProfileMetric(label: 'Taux presence moyen', value: '73.4%'),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () async {
              await ref.read(authStateProvider.notifier).logout();
              // GoRouter guard redirect to login automatically
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Deconnexion'),
          ),
        ],
      ),
    );
  }
}

class _ProfileMetric extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(
          value,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
