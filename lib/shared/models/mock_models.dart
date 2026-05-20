import 'package:flutter/material.dart';

enum EventStatus { live, upcoming, past, draft }

class EventSummary {
  final String id;
  final String title;
  final String location;
  final DateTime startsAt;
  final int registered;
  final int capacity;
  final EventStatus status;
  final String imageUrl;
  final String description;

  const EventSummary({
    required this.id,
    required this.title,
    required this.location,
    required this.startsAt,
    required this.registered,
    required this.capacity,
    required this.status,
    required this.imageUrl,
    required this.description,
  });

  double get fillRate => capacity == 0 ? 0 : registered / capacity;

  String get statusLabel {
    switch (status) {
      case EventStatus.live:
        return 'En cours';
      case EventStatus.upcoming:
        return 'A venir';
      case EventStatus.past:
        return 'Passe';
      case EventStatus.draft:
        return 'Brouillon';
    }
  }

  Color statusColor(BuildContext context) {
    switch (status) {
      case EventStatus.live:
        return Colors.green.shade700;
      case EventStatus.upcoming:
        return Theme.of(context).colorScheme.primary;
      case EventStatus.past:
        return Colors.blueGrey;
      case EventStatus.draft:
        return Colors.orange.shade700;
    }
  }
}

enum ParticipantStatus { present, absent, notScanned }

class ParticipantSummary {
  final String id;
  final String name;
  final String email;
  final String phone;
  final ParticipantStatus status;
  final String registeredAt;
  final String? entryTime;

  const ParticipantSummary({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.status,
    required this.registeredAt,
    this.entryTime,
  });

  String get statusLabel {
    switch (status) {
      case ParticipantStatus.present:
        return entryTime == null ? 'Present' : 'Present $entryTime';
      case ParticipantStatus.absent:
        return 'Absent';
      case ParticipantStatus.notScanned:
        return 'Non scanne';
    }
  }
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String timeLabel;
  final IconData icon;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.icon,
    required this.isRead,
  });
}

class AttendanceScan {
  final String participantName;
  final String action;
  final String time;

  const AttendanceScan({
    required this.participantName,
    required this.action,
    required this.time,
  });
}

class MockData {
  static final events = <EventSummary>[
    EventSummary(
      id: 'event-1',
      title: 'Conference Flutter Tunisia',
      location: 'Palais des Congres, Tunis',
      startsAt: DateTime(2026, 6, 12, 9),
      registered: 234,
      capacity: 300,
      status: EventStatus.live,
      imageUrl:
          'https://images.unsplash.com/photo-1505373877841-8d25f7d46678?auto=format&fit=crop&w=1200&q=80',
      description:
          'Journee professionnelle autour de Flutter, du mobile moderne et des architectures produit.',
    ),
    EventSummary(
      id: 'event-2',
      title: 'Startup Demo Day',
      location: 'The Dot, Lac 1',
      startsAt: DateTime(2026, 6, 18, 14),
      registered: 186,
      capacity: 220,
      status: EventStatus.upcoming,
      imageUrl:
          'https://images.unsplash.com/photo-1515169067865-5387ec356754?auto=format&fit=crop&w=1200&q=80',
      description:
          'Rencontre investisseurs, startups et partenaires ecosysteme avec sessions pitch et networking.',
    ),
    EventSummary(
      id: 'event-3',
      title: 'Workshop Design System',
      location: 'Sousse Innovation Hub',
      startsAt: DateTime(2026, 5, 8, 10),
      registered: 72,
      capacity: 80,
      status: EventStatus.past,
      imageUrl:
          'https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1200&q=80',
      description:
          'Atelier pratique pour construire des composants UI scalables et accessibles.',
    ),
    EventSummary(
      id: 'event-4',
      title: 'Seminaire Data & IA',
      location: 'Hotel Africa, Tunis',
      startsAt: DateTime(2026, 7, 2, 8, 30),
      registered: 54,
      capacity: 180,
      status: EventStatus.draft,
      imageUrl:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=1200&q=80',
      description:
          'Evenement en preparation autour des usages IA dans les plateformes de gestion.',
    ),
    EventSummary(
      id: 'event-5',
      title: 'Festival des Technologies',
      location: 'Cité de la Culture, Tunis',
      startsAt: DateTime(2026, 8, 15, 9, 0),
      registered: 412,
      capacity: 500,
      status: EventStatus.upcoming,
      imageUrl:
          'https://images.unsplash.com/photo-1511578314322-379aeb229780?auto=format&fit=crop&w=1200&q=80',
      description:
          'Le plus grand rassemblement technologique de l\'été avec des stands immersifs et des keynotes exceptionnelles.',
    ),
  ];

  static const participants = <ParticipantSummary>[
    ParticipantSummary(
      id: 'p-1',
      name: 'Mohamed Ben Ali',
      email: 'mohamed.benali@email.com',
      phone: '+216 22 100 200',
      status: ParticipantStatus.present,
      registeredAt: '10 mai',
      entryTime: '09:15',
    ),
    ParticipantSummary(
      id: 'p-2',
      name: 'Sarah Trabelsi',
      email: 'sarah.trabelsi@email.com',
      phone: '+216 55 210 310',
      status: ParticipantStatus.notScanned,
      registeredAt: '12 mai',
    ),
    ParticipantSummary(
      id: 'p-3',
      name: 'Yassine Mansouri',
      email: 'yassine.m@email.com',
      phone: '+216 98 430 120',
      status: ParticipantStatus.present,
      registeredAt: '13 mai',
      entryTime: '09:32',
    ),
    ParticipantSummary(
      id: 'p-4',
      name: 'Nour Haddad',
      email: 'nour.haddad@email.com',
      phone: '+216 29 770 330',
      status: ParticipantStatus.absent,
      registeredAt: '15 mai',
    ),
  ];

  static const notifications = <AppNotification>[
    AppNotification(
      id: 'n-1',
      title: 'Nouvelle reservation',
      body: 'Sarah Trabelsi vient de s inscrire a Conference Flutter Tunisia.',
      timeLabel: 'Il y a 5 min',
      icon: Icons.confirmation_number_outlined,
      isRead: false,
    ),
    AppNotification(
      id: 'n-2',
      title: 'Check-in enregistre',
      body: 'Mohamed Ben Ali a ete scanne a l entree.',
      timeLabel: 'Il y a 12 min',
      icon: Icons.login_rounded,
      isRead: false,
    ),
    AppNotification(
      id: 'n-3',
      title: 'Evenement bientot complet',
      body: 'Startup Demo Day a depasse 80% de capacite.',
      timeLabel: 'Hier',
      icon: Icons.warning_amber_rounded,
      isRead: true,
    ),
  ];

  static const scans = <AttendanceScan>[
    AttendanceScan(
        participantName: 'Mohamed Ben Ali', action: 'Entree', time: '09:15'),
    AttendanceScan(
        participantName: 'Yassine Mansouri', action: 'Entree', time: '09:32'),
    AttendanceScan(
        participantName: 'Amina Saidi', action: 'Sortie', time: '10:05'),
    AttendanceScan(
        participantName: 'Nour Haddad', action: 'Entree', time: '10:18'),
  ];
}
