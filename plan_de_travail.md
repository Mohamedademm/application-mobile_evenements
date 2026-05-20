# 📱 PLAN DE TRAVAIL — FRONTEND FLUTTER
## Application Mobile Administrateur · Plateforme Événements

---

> **Version** : 1.0 · **Date** : Mai 2025 · **Statut** : 🟡 En cours de validation  
> **Framework** : Flutter 3.x · **Langage** : Dart 3.x (null safety)  
> **Périmètre** : Frontend uniquement (UI, animations, state management, navigation)

---

## 🎯 Vision Design

L'application doit incarner un outil de gestion **premium** et **professionnel**, taillé pour un administrateur exigeant. L'interface s'inspire des meilleures pratiques de **Material Design 3**, tout en adoptant une identité visuelle exclusive — marine profond, glassmorphisme, micro-animations fluides — pour une expérience à la fois élégante et fonctionnelle.

---

## 🎨 Système de Design (Design Tokens)

### Palette de couleurs — Thème Clair & Sombre

| Token | Clair (HEX) | Sombre (HEX) | Usage |
|---|---|---|---|
| `colorPrimary` | `#1A3A5C` | `#4A90D9` | Couleur principale, boutons CTA |
| `colorPrimaryVariant` | `#2563A8` | `#2563A8` | Hover, focus, états actifs |
| `colorAccent` | `#3B82C4` | `#60A5FA` | Icônes, liens, highlights |
| `colorSuccess` | `#166534` | `#4ADE80` | Badges "Présent", check-in |
| `colorDanger` | `#991B1B` | `#F87171` | Erreurs, annulations, alertes |
| `colorWarning` | `#92400E` | `#FCD34D` | Capacité proche, avertissements |
| `colorInfo` | `#1E40AF` | `#93C5FD` | Informations, en cours |
| `colorSurface` | `#FFFFFF` | `#1E293B` | Fond des cartes |
| `colorBackground` | `#F1F5F9` | `#0F172A` | Fond général de l'app |
| `colorOnSurface` | `#111827` | `#F1F5F9` | Texte principal |
| `colorOnSurfaceSub` | `#6B7280` | `#94A3B8` | Texte secondaire |
| `colorBorder` | `#E2E8F0` | `#334155` | Contours, séparateurs |
| `colorGlass` | `rgba(255,255,255,0.08)` | `rgba(255,255,255,0.05)` | Effet glassmorphisme |

### Typographie — Inter + Roboto Mono

| Style | Font | Taille | Poids | Usage |
|---|---|---|---|---|
| `displayLarge` | Inter | 28sp | 700 | Titres de page |
| `displayMedium` | Inter | 22sp | 700 | Titres de section |
| `titleLarge` | Inter | 18sp | 600 | En-têtes de cartes |
| `titleMedium` | Inter | 15sp | 600 | Sous-titres |
| `bodyLarge` | Inter | 14sp | 400 | Corps de texte |
| `bodyMedium` | Inter | 13sp | 400 | Labels, descriptions |
| `labelSmall` | Inter | 11sp | 500 | Badges, chips |
| `monoNormal` | Roboto Mono | 13sp | 400 | ID, codes, chiffres live |

### Espacements & Radiis

```
Spacing: 4 · 8 · 12 · 16 · 20 · 24 · 32 · 48
Border Radius: Carte→16px · Bouton→12px · Chip→24px · Avatar→50% · Bottom Nav→24px
Élévation: 0 · 1 · 2 · 4 · 8 (shadow légère en dark, ombre froide en light)
```

---

## 📦 Bibliothèques Frontend Sélectionnées

### UI & Animations — Le Cœur Visuel

| Bibliothèque | Version | Rôle | Justification |
|---|---|---|---|
| `flutter_animate` | `^4.5` | Micro-animations déclaratives | API chaînable ultra-simple : `.animate().fadeIn().slideY()` |
| `animations` | `^2.0` | Transitions entre pages (Material Motion) | Transitions fluides : Container Transform, Shared Axis |
| `shimmer` | `^3.0` | Skeleton loading screens | Effet shimmer natif hautes perfs |
| `lottie` | `^3.1` | Animations JSON (Lottie/After Effects) | Illustrations states vides, succès, erreurs |
| `fl_chart` | `^0.68` | Graphiques : LineChart, BarChart, PieChart | Personnalisation totale, animation d'entrée |
| `glassmorphism` | `^3.0` | Effet verre / frosted glass | Pour cartes stats premium |
| `flutter_staggered_animations` | `^1.1` | Animation en cascade sur les listes | Listes qui "entrent" de façon dynamique |
| `gap` | `^3.0` | Espacements sémantiques (`Gap(16)`) | Remplace `SizedBox` partout |

### Navigation & State Management

| Bibliothèque | Version | Rôle |
|---|---|---|
| `go_router` | `^13.x` | Routing déclaratif, deep links, guards |
| `flutter_riverpod` | `^2.5` | State management réactif avec `AsyncValue` |
| `riverpod_annotation` | `^2.3` | Code generation pour providers |

### Données & Réseau

| Bibliothèque | Version | Rôle |
|---|---|---|
| `dio` | `^5.4` | Client HTTP, intercepteurs JWT, retry |
| `flutter_secure_storage` | `^9.0` | Stockage chiffré tokens (Keystore) |
| `hive_flutter` | `^1.1` | Cache local structuré hors-ligne |
| `cached_network_image` | `^3.3` | Images réseau avec cache + placeholder |
| `connectivity_plus` | `^5.0` | Détection réseau temps réel |
| `socket_io_client` | `^2.0` | WebSocket présence live |

### Notifications & Permissions

| Bibliothèque | Version | Rôle |
|---|---|---|
| `firebase_messaging` | `^14.x` | Notifications push FCM |
| `flutter_local_notifications` | `^17.0` | Notifs foreground + actions |
| `permission_handler` | `^11.0` | Gestion permissions runtime |

### Utilitaires

| Bibliothèque | Version | Rôle |
|---|---|---|
| `intl` | `^0.19` | Formatage dates/nombres FR/EN |
| `google_fonts` | `^6.2` | Police Inter directement depuis Google Fonts |
| `flutter_svg` | `^2.0` | Icônes SVG vectorielles |
| `url_launcher` | `^6.2` | Ouvrir email, téléphone, liens |
| `share_plus` | `^7.2` | Partager export PDF/CSV |
| `freezed` | `^2.4` | Modèles immutables avec `copyWith` |
| `json_serializable` | `^6.7` | Sérialisation JSON automatique |
| `logger` | `^2.3` | Logs structurés (désactivés en release) |

---

## 🗂️ Architecture des Dossiers — Structure Détaillée

```
lib/
├── core/
│   ├── theme/
│   │   ├── app_theme.dart          ← ThemeData light + dark complets
│   │   ├── app_colors.dart         ← Tous les tokens couleur
│   │   ├── app_typography.dart     ← TextTheme avec Inter/Roboto Mono
│   │   ├── app_spacing.dart        ← Constantes espacements
│   │   └── app_decorations.dart   ← BoxDecoration, gradients, shadows
│   ├── network/
│   │   ├── dio_client.dart         ← Dio singleton + configuration
│   │   ├── auth_interceptor.dart   ← Auto-refresh JWT transparent
│   │   └── api_exception.dart      ← Gestion centralisée erreurs
│   ├── router/
│   │   ├── app_router.dart         ← go_router déclaratif
│   │   └── auth_guard.dart         ← Redirection si non authentifié
│   ├── extensions/
│   │   ├── context_extensions.dart ← BuildContext helpers
│   │   ├── date_extensions.dart    ← formatRelative(), toFrench()
│   │   └── num_extensions.dart     ← toPercent(), toCompact() (1.2K)
│   └── utils/
│       ├── validators.dart
│       └── constants.dart
│
├── features/
│   ├── auth/
│   │   ├── screens/
│   │   │   ├── splash_screen.dart
│   │   │   └── login_screen.dart
│   │   ├── providers/
│   │   │   └── auth_provider.dart
│   │   └── services/
│   │       └── auth_service.dart
│   │
│   ├── dashboard/
│   │   ├── screens/
│   │   │   └── dashboard_screen.dart
│   │   ├── providers/
│   │   │   └── stats_provider.dart
│   │   ├── models/
│   │   │   ├── stats_model.dart
│   │   │   └── timeline_model.dart
│   │   └── services/
│   │       └── stats_service.dart
│   │
│   ├── events/
│   │   ├── screens/
│   │   │   ├── events_list_screen.dart
│   │   │   └── event_detail_screen.dart
│   │   ├── providers/
│   │   │   └── events_provider.dart
│   │   ├── models/
│   │   │   └── event_model.dart
│   │   └── services/
│   │       └── events_service.dart
│   │
│   ├── attendance/
│   │   ├── screens/
│   │   │   └── attendance_screen.dart
│   │   ├── providers/
│   │   │   └── attendance_provider.dart
│   │   └── services/
│   │       └── websocket_service.dart
│   │
│   ├── participants/
│   │   ├── screens/
│   │   │   └── participants_screen.dart
│   │   ├── providers/
│   │   │   └── participants_provider.dart
│   │   └── models/
│   │       └── participant_model.dart
│   │
│   ├── notifications/
│   │   ├── screens/
│   │   │   └── notifications_screen.dart
│   │   ├── providers/
│   │   │   └── notifications_provider.dart
│   │   └── services/
│   │       └── fcm_service.dart
│   │
│   └── profile/
│       ├── screens/
│       │   ├── profile_screen.dart
│       │   └── settings_screen.dart
│       └── providers/
│           └── settings_provider.dart
│
└── shared/
    ├── widgets/
    │   ├── cards/
    │   │   ├── stat_card.dart          ← Carte statistique avec glassmorphisme
    │   │   ├── event_card.dart         ← Carte événement avec image hero
    │   │   └── participant_card.dart   ← Fiche participant
    │   ├── badges/
    │   │   ├── status_badge.dart       ← Pill coloré : Live/À venir/Passé
    │   │   └── live_badge.dart         ← Badge animé pulsant rouge/vert
    │   ├── charts/
    │   │   ├── line_chart_widget.dart  ← Graphique inscriptions (fl_chart)
    │   │   ├── bar_chart_widget.dart   ← Barres comparatives
    │   │   └── pie_chart_widget.dart   ← Camembert présence/absences
    │   ├── states/
    │   │   ├── loading_shimmer.dart    ← Skeleton screens
    │   │   ├── error_state_widget.dart ← Erreur + bouton retry
    │   │   └── empty_state_widget.dart ← Illustration + CTA
    │   ├── dialogs/
    │   │   └── confirmation_dialog.dart
    │   ├── navigation/
    │   │   └── bottom_nav_bar.dart     ← Nav bar avec badge dynamique
    │   └── misc/
    │       ├── section_header.dart
    │       ├── attendance_counter.dart ← Compteur live animé
    │       └── offline_banner.dart     ← Bandeau jaune mode hors-ligne
    └── models/
        ├── pagination_model.dart
        └── api_response_model.dart
```

---

## 🖼️ Écrans — Spécifications Frontend Détaillées

### 1. 🌊 Écran Splash

**Objectif** : Première impression mémorable + check de session silencieux.

| Élément | Détail technique |
|---|---|
| Fond | Gradient vertical `#0F172A → #1A3A5C` (dark) / `#1A3A5C → #2563A8` (light) |
| Logo | SVG centré, animation `flutter_animate` : `.scale(begin:0.6).fadeIn(duration:800ms)` |
| Indicateur | `CircularProgressIndicator` adaptatif, couleur accent `#3B82C4`, strokeWidth:2 |
| Animation sortie | Shared Axis Transition (Z) vers Login ou Dashboard |
| Durée max | 2s — timeout + fallback vers login si API lente |

**Animations Flutter Animate :**
```dart
logo
  .animate(onPlay: (c) => c.repeat(reverse: true))
  .shimmer(duration: 1200.ms, color: Colors.white24)
  .then()
  .scale(begin: const Offset(0.95, 0.95), end: Offset.one)
```

---

### 2. 🔐 Écran Login

**Objectif** : Connexion sécurisée avec une UX premium, sans friction.

| Zone | Composants | Animations |
|---|---|---|
| Fond | Gradient diagonal + motif géométrique SVG subtil | Parallax au scroll du clavier |
| Logo + Titre | Logo 72px + titre "Admin Panel" + sous-titre | FadeIn + SlideY(+20px → 0) delay:200ms |
| Card formulaire | `Container` glassmorphisme : `BackdropFilter blur(10)`, fond blanc 8% | SlideY(+40px → 0) delay:400ms |
| Champ email | `TextFormField` stylisé, icône envelope prefix | Border animée focus primary |
| Champ password | `TextFormField` + toggle visibility icon suffix | |
| Bouton Se connecter | Gradient `#1A3A5C→#2563A8`, radius 12px, height 52px | Loading state : spinner inline |
| Lien mot de passe | Texte sous-ligné couleur accent | Ripple |

**États du bouton :**
```
[Idle]     → Gradient bleu  · texte blanc · ombres légères
[Loading]  → Désactivé · spinner inline · opacité 0.8
[Error]    → Shake animation 300ms · bordure rouge
[Success]  → Check icon · pulse vert · transition Dashboard
```

---

### 3. 📊 Dashboard

**Objectif** : Vue synthétique, données temps réel, impact visuel immédiat.

#### En-tête personnalisée
```
┌─────────────────────────────────────────────┐
│  👋 Bonjour, Mohamed           [🔔] [Avatar] │
│  Mardi 20 mai 2025                           │
└─────────────────────────────────────────────┘
```
- Avatar circulaire `CachedNetworkImage` avec fallback initiales colorées
- Badge notifications rouge pulsant si nb > 0

#### Cartes Statistiques (2 colonnes)
```
┌──────────────────┐ ┌──────────────────┐
│  📋 INSCRITS      │ │  ✅ PRÉSENTS      │
│  2 847           │ │    1 203          │
│  +12% ce mois    │ │    ce mois        │
└──────────────────┘ └──────────────────┘
┌──────────────────┐ ┌──────────────────┐
│  📈 TAUX         │ │  📅 À VENIR       │
│  73.4%           │ │    8 événements   │
│  ████████░░░     │ │    prochain: 3j   │
└──────────────────┘ └──────────────────┘
```

**Spécification `StatCard` :**
- Fond : glassmorphisme ou surface selon thème
- Icône emoji ou SVG dans container coloré arrondi
- Nombre : `TweenAnimationBuilder` count-up au chargement
- Tendance : flèche verte/rouge + pourcentage
- Hover : légère élévation + scale(1.02)

#### Graphique d'Inscriptions
- `LineChart` fl_chart avec gradient sous la courbe (fill area)
- Couleur ligne : `#3B82C4`, épaisseur 2.5px
- Toggle `7j / 30j / 90j` en chips animés
- Tooltip personnalisé au touch : fond foncé, coins arrondis
- Animation d'entrée : courbe qui se dessine de gauche à droite (1200ms)

#### Section Événements En Cours
- Scroll horizontal (PageView snapping)
- `EventCard` avec badge `🔴 LIVE` pulsant
- Barre de progression inscrits/capacité animée
- Fond : image de l'événement + overlay gradient

#### Section Prochains Événements
- Liste verticale avec `flutter_staggered_animations`
- Chaque card entre avec `FadeInRight` décalé de 100ms

---

### 4. 📋 Liste des Événements

**Objectif** : Trouver un événement rapidement via filtres, scroll infini.

#### AppBar
```
[← Événements]                          [🔍] [⚙️]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Tous▼]  [À venir]  [En cours 🔴]  [Passés]
```
- Tabs avec indicateur animé (slide) couleur primaire
- Compteur entre parenthèses par onglet

#### `EventCard` — Spécification Complète
```
┌─────────────────────────────────────────────┐
│ [Image 120px]  Conférence Flutter 2025       │
│                📍 Tunis, Palais des Congrès  │
│                📅 Ven. 23 mai · 09h00        │
│                ━━━━━━━━━━━━━━━               │
│                👥 234 / 300   🟢 En cours    │
│                [████████░░]  78%             │
└─────────────────────────────────────────────┘
```
- Image : `CachedNetworkImage` + shimmer placeholder
- Status badge : pill coloré animé
- Progress bar : couleur dynamique (vert<80%, orange 80-95%, rouge>95%)
- Tap → `Hero` animation sur l'image vers le détail

---

### 5. 🔍 Détail d'un Événement

**Objectif** : Vue complète d'un événement avec onglets et données live.

#### SliverAppBar (CollapsingToolbar)
- Image hero en parallax (expandedHeight: 240px)
- Titre flottant qui slide vers l'AppBar au scroll
- Gradient overlay bas pour lisibilité du titre
- Bouton retour avec fond semi-transparent

#### TabBar — 3 onglets
```
[👥 Participants] [✅ Présence] [📊 Statistiques]
```
- `TabBarView` avec transitions fluides
- Chaque onglet charge de façon indépendante (lazy)

---

### 6. 👥 Liste des Participants

**`ParticipantCard` — Spécification**
```
[Avatar 48px] Mohamed Ben Ali
              📧 m.ali@email.com · 📞 +216 xx xxx xxx
              Inscrit le 10 mai · [🟢 Présent 09:15]
              [📧 Email]  [📞 Appeler]  [⋯ Plus]
```
- Avatar : initiales colorées (hash du nom → couleur HSL)
- Status chip : `Présent`(vert) / `Absent`(rouge) / `Non scanné`(gris)
- Actions rapides : URL Launcher pour email/téléphone
- Long press → bottom sheet avec toutes les actions

---

### 7. 🔔 Notifications

**`NotificationItem`**
```
[🎟️]  Nouvelle réservation                ●  [non lu]
       Ahmed T. vient de s'inscrire à...
       Il y a 5 minutes
───────────────────────────────────────────────────
[✅]  Check-in enregistré                     [lu]
       Participant scanné à l'entrée de...
       Hier à 14h23
```
- Fond légèrement teinté si non lu
- Dot indicateur bleu animé si non lu
- Swipe to dismiss → marquer comme lu (Dismissible widget)
- Groupe par date : Aujourd'hui / Hier / Cette semaine

---

### 8. 👤 Profil & Paramètres

**Paramètres**
```
Section NOTIFICATIONS
  ┣ Nouvelles réservations    [🟢 ON]
  ┣ Check-ins                 [🟢 ON]
  ┣ Annulations               [🟢 ON]
  └ Résumé quotidien          [⚫ OFF]

Section APPARENCE
  ┣ Thème                     [Système ▼]
  └ Langue                    [Français ▼]

Section DONNÉES
  └ Vider le cache            [Bouton]

Section SÉCURITÉ
  └ Biométrie                 [⚫ OFF]
```
- Chaque toggle : `Switch.adaptive` stylisé couleur primaire
- Animations de transition de section avec `AnimatedSwitcher`

---

## 🎭 Composants UI — Bibliothèque de Widgets

| Widget | Description | Techno |
|---|---|---|
| `AppStatCard` | Carte stat avec count-up, icône, tendance | `flutter_animate` + `TweenAnimationBuilder` |
| `AppEventCard` | Carte événement hero, progress bar, badge | `Hero` + `CachedNetworkImage` |
| `AppParticipantCard` | Fiche participant avec avatar initiales | `CircleAvatar` personnalisé |
| `AppStatusBadge` | Pill coloré : Live/À venir/Passé/Brouillon | `AnimatedContainer` |
| `AppLiveBadge` | Badge 🔴 animé pulsant pour events live | `flutter_animate` pulse loop |
| `AppLoadingShimmer` | Skeleton screen matching la vraie structure | `shimmer` package |
| `AppErrorState` | Illustration Lottie + message + retry | `lottie` package |
| `AppEmptyState` | Illustration Lottie + CTA | `lottie` package |
| `AppLineChart` | Courbe inscriptions configurable | `fl_chart` |
| `AppBarChart` | Barres comparatives | `fl_chart` |
| `AppPieChart` | Camembert présence/absences | `fl_chart` |
| `AttendanceCounter` | Compteur live animé + WebSocket badge | `TweenAnimationBuilder` |
| `OfflineBanner` | Bandeau jaune hors-ligne avec timestamp | `AnimatedSlide` |
| `AppBottomNavBar` | Navigation principale avec badges | `NavigationBar` Material 3 |
| `ConfirmationDialog` | Dialog confirmation destructive | `showDialog` custom |

---

## ✨ Stratégie d'Animation

### Hiérarchie des animations

```
Niveau 1 — Transitions de pages (go_router + animations package)
  ├── Login → Dashboard       : Fade + Scale (Container Transform)
  ├── Dashboard → Détail      : Hero image + Shared Axis Z
  └── Entre onglets           : Shared Axis X (horizontal)

Niveau 2 — Entrée de composants (flutter_animate)
  ├── Cartes stats            : FadeIn + SlideY staggered 100ms
  ├── Listes                  : FadeInRight staggered (staggered_animations)
  └── Graphiques              : Draw animation gauche→droite

Niveau 3 — Micro-animations
  ├── Bouton CTA              : Scale ripple + loading spinner
  ├── Badge notifications     : Pulse si nouveau · Scale(0→1) si apparition
  ├── Compteurs live          : TweenAnimationBuilder count-up
  ├── Live badge              : Opacity 1↔0.3 boucle 1s
  ├── Barre de progression    : AnimatedFractionallySizedBox
  └── Themes switch           : AnimatedTheme smooth 300ms

Niveau 4 — États de feedback
  ├── Erreur login            : ShakeX 3 fois 80ms
  ├── Pull-to-refresh         : RefreshIndicator natif
  └── Swipe dismiss           : Dismissible avec fond coloré
```

### Durées standard

| Catégorie | Durée | Usage |
|---|---|---|
| Micro | 100-150ms | Ripple, hover states |
| Short | 200-300ms | Apparition composants, feedback |
| Medium | 400-600ms | Transitions de page, cartes |
| Long | 800-1200ms | Graphiques, animations d'entrée complexes |
| Loops | 1000-2000ms | Live badge, shimmer |

---

## 🌙 Dark Mode — Stratégie Complète

Le dark mode est un **citoyen de première classe**, pas une réflexion après coup.

### Mapping des surfaces en dark mode

| Surface | Light | Dark |
|---|---|---|
| Background | `#F1F5F9` | `#0F172A` |
| Surface cards | `#FFFFFF` | `#1E293B` |
| Surface elevated | `#FFFFFF` + shadow | `#263348` |
| Glassmorphism | `rgba(255,255,255,0.6)` | `rgba(255,255,255,0.06)` |
| Gradient AppBar | `#1A3A5C → #2563A8` | `#0F172A → #1E293B` |
| Borders | `#E2E8F0` | `#334155` |
| Text primary | `#111827` | `#F1F5F9` |
| Text secondary | `#6B7280` | `#94A3B8` |

### Gestion du thème avec Riverpod

```dart
@riverpod
class ThemeNotifier extends _$ThemeNotifier {
  @override
  ThemeMode build() => ThemeMode.system;  // Défaut: système

  void setLight() => state = ThemeMode.light;
  void setDark() => state = ThemeMode.dark;
  void setSystem() => state = ThemeMode.system;
}
```

---

## 📅 Planning de Développement Frontend

### Vue d'ensemble (Gantt simplifié)

```
Semaine  │ S1  │ S2  │ S3  │ S4  │ S5  │ S6  │ S7  │ S8  │
─────────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┤
Phase 0  │ ███ │     │     │     │     │     │     │     │
Phase 1  │ ███ │ ███ │     │     │     │     │     │     │
Phase 2  │     │ ███ │ ███ │     │     │     │     │     │
Phase 3  │     │     │ ███ │ ███ │     │     │     │     │
Phase 4  │     │     │     │ ███ │ ███ │     │     │     │
Phase 5  │     │     │     │     │ ███ │ ███ │     │     │
Phase 6  │     │     │     │     │     │ ███ │ ███ │     │
Phase 7  │     │     │     │     │     │     │ ███ │ ███ │
```

---

### ⚙️ Phase 0 — Setup & Architecture (3-4 jours)

**Objectif :** Fondations solides, zero dette technique dès le départ.

- [ ] Créer le projet Flutter : `flutter create event_admin_app --org com.monentreprise`
- [ ] Configurer `pubspec.yaml` avec toutes les dépendances listées
- [ ] Télécharger Google Fonts Inter (assets/fonts/)
- [ ] Créer la structure de dossiers complète
- [ ] Implémenter `app_colors.dart` — tous les tokens couleur
- [ ] Implémenter `app_typography.dart` — TextTheme complet avec Inter
- [ ] Implémenter `app_theme.dart` — ThemeData light + dark
- [ ] Implémenter `app_spacing.dart` — constantes d'espacement
- [ ] Configurer `main.dart` avec `ProviderScope` + `MaterialApp.router`
- [ ] Configurer Firebase (google-services.json)
- [ ] Setup `app_router.dart` avec go_router (routes placeholder)
- [ ] Configurer Hive + adapters de base
- [ ] Setup `dio_client.dart` + `auth_interceptor.dart`

**Livrable :** App qui démarre, thème appliqué, structure propre.

---

### 🔐 Phase 1 — Auth & Navigation (4-5 jours)

**Objectif :** Connexion fonctionnelle et navigation de base.

- [ ] **SplashScreen** : gradient, logo animé, check session
- [ ] **LoginScreen** : formulaire glassmorphisme, validations, états
- [ ] **auth_provider.dart** : `AsyncNotifier` login/logout/session
- [ ] **auth_service.dart** : appels API + stockage secure storage
- [ ] **auth_interceptor.dart** : refresh token automatique
- [ ] **BottomNavBar** : 4 onglets Material 3, badges dynamiques
- [ ] **Routes** : guards d'auth go_router
- [ ] Tests : login/logout, auto-login, gestion erreurs 401/429

**Animations à implémenter :**
- Splash : logo scale + shimmer loop
- Login card : slideY + fadeIn
- Bouton loading : spinner inline
- Erreur : shake animation
- Transition splash → login/dashboard : fade

---

### 📊 Phase 2 — Dashboard (5-6 jours)

**Objectif :** Tableau de bord visuellement impactant.

- [ ] **DashboardScreen** layout global avec `CustomScrollView`
- [ ] **AppStatCard** : glassmorphisme, count-up, tendance
- [ ] **stats_provider.dart** : fetch + cache 5min
- [ ] **AppLineChart** : fl_chart avec gradient fill, tooltip custom
- [ ] Toggle 7j/30j/90j avec `AnimatedSwitcher`
- [ ] Section events en cours : `PageView` horizontal avec `Hero`
- [ ] Section prochains events : staggered list animation
- [ ] **OfflineBanner** : détection connexion + bandeau jaune
- [ ] **AppLoadingShimmer** : skeleton matching le layout réel
- [ ] **AppErrorState** : Lottie animation + retry
- [ ] Pull-to-refresh complet
- [ ] Cache Hive (TTL 5 min)

---

### 📋 Phase 3 — Module Événements (6-7 jours)

- [ ] **EventsListScreen** : TabBar filtres, recherche debounce
- [ ] **AppEventCard** : image, progress bar dynamique, Hero setup
- [ ] **events_provider.dart** : pagination infinite scroll, filtres
- [ ] **EventDetailScreen** : SliverAppBar parallax, TabBar 3 onglets
- [ ] Onglet Statistiques : BarChart + PieChart
- [ ] **AppStatusBadge** : tous les statuts avec couleurs
- [ ] Skeleton screens pour chaque état
- [ ] Tests de navigation Hero image

---

### 👥 Phase 4 — Participants & Présence Live (5-6 jours)

- [ ] **ParticipantsScreen** : filtres chips, recherche locale, infinite scroll
- [ ] **AppParticipantCard** : avatar initiales, status, actions URL launcher
- [ ] **participants_provider.dart** : pagination + filtres + search
- [ ] **websocket_service.dart** : connexion socket_io, reconnexion auto
- [ ] **AttendanceScreen** : compteurs live animés, flux scans
- [ ] **AttendanceCounter** : `TweenAnimationBuilder` pour chiffres
- [ ] **AppLiveBadge** : animation pulsante verte/rouge
- [ ] `AnimatedList` pour flux des scans entrants
- [ ] Stratégie reconnexion (5s retry → 3 échecs → polling 15s)

---

### 🔔 Phase 5 — Notifications Push (4-5 jours)

- [ ] **fcm_service.dart** : init Firebase, permission, token registration
- [ ] Configuration foreground notifications (`flutter_local_notifications`)
- [ ] **NotificationsScreen** : liste groupée par date, badges non-lus
- [ ] **NotificationItem** : swipe to dismiss, dot indicateur
- [ ] **notifications_provider.dart** : fetch historique, mark as read
- [ ] Gestion tap notification → navigation go_router deep link
- [ ] Badge onglet Notifs (Bottom Nav) réactif

---

### ⚙️ Phase 6 — Profil, Paramètres, Dark Mode, Hors-ligne (4-5 jours)

- [ ] **ProfileScreen** : hero avatar, stats admin
- [ ] **SettingsScreen** : tous les toggles, thème, langue
- [ ] **ThemeNotifier** : switch clair/sombre/système avec `AnimatedTheme`
- [ ] Persistance paramètres dans Hive
- [ ] Mode hors-ligne complet : bandeau, désactivation actions
- [ ] Verrouillage biométrique (`local_auth`)
- [ ] Bouton "Vider le cache" avec confirmation

---

### 🧪 Phase 7 — Tests, Polish & Build Release (4-5 jours)

- [ ] Audit visuel complet : dark mode, tablette, petits écrans
- [ ] Tests unitaires providers (≥70% couverture)
- [ ] Tests widget composants partagés
- [ ] Checklist recette manuelle complète
- [ ] Optimisation performances : `const` widgets, `RepaintBoundary`
- [ ] Configuration Crashlytics
- [ ] Build APK debug → test interne
- [ ] Build APK release signé
- [ ] Build App Bundle Google Play
- [ ] Documentation README technique

---

## 📐 Standards de Code

### Conventions de nommage

| Contexte | Convention | Exemple |
|---|---|---|
| Fichiers | snake_case | `event_detail_screen.dart` |
| Classes | PascalCase | `EventDetailScreen` |
| Variables | camelCase | `isLoading`, `eventList` |
| Constantes | kCamelCase | `kPrimaryColor`, `kBorderRadius` |
| Widgets | PascalCase + App prefix | `AppEventCard`, `AppStatCard` |
| Providers | camelCase + Provider suffix | `eventsProvider`, `statsProvider` |

### Règles de qualité

> [!IMPORTANT]
> - **Pas de `setState` dans les features** — tout passe par Riverpod
> - **Chaque écran a ses 3 états** : loading (shimmer) / success / error
> - **Widgets `const` partout** où possible (perf Flutter)
> - **Aucune logique business dans les widgets** — uniquement dans les providers
> - **Chaque image réseau** : `CachedNetworkImage` avec placeholder shimmer
> - **Chaque action destructive** : `ConfirmationDialog` obligatoire

---

## 📁 Assets à Préparer

| Asset | Format | Dimensions | Usage |
|---|---|---|---|
| `logo.svg` | SVG | Vectoriel | Splash, Login, AppBar |
| `logo_dark.svg` | SVG | Vectoriel | Version claire pour fond sombre |
| `placeholder_event.png` | PNG | 800×400px | Image par défaut événements |
| `placeholder_avatar.png` | PNG | 200×200px | Avatar utilisateur par défaut |
| `empty_events.json` | Lottie | — | État vide liste événements |
| `empty_notifications.json` | Lottie | — | État vide notifications |
| `error_network.json` | Lottie | — | Erreur réseau |
| `success.json` | Lottie | — | Actions réussies |
| `Inter-Regular.ttf` | TTF | — | Police principale |
| `Inter-Medium.ttf` | TTF | — | |
| `Inter-SemiBold.ttf` | TTF | — | |
| `Inter-Bold.ttf` | TTF | — | |

> 💡 **Lottie files** : disponibles gratuitement sur lottiefiles.com · Chercher : "empty state", "no wifi", "success checkmark"

---

## 🚀 Commandes Essentielles

```bash
# Créer le projet
flutter create event_admin_app --org com.monentreprise.events

# Installer les dépendances
flutter pub get

# Générer le code (freezed, riverpod, json_serializable)
dart run build_runner build --delete-conflicting-outputs

# Lancer en développement
flutter run

# Build APK debug (tests)
flutter build apk --debug

# Build APK release signé
flutter build apk --release --obfuscate --split-debug-info=build/symbols/

# Build App Bundle (Play Store)
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols/

# Analyser la qualité du code
flutter analyze

# Lancer les tests
flutter test --coverage

# Vérifier les performances (profile mode)
flutter run --profile
```

---

## 📊 Indicateurs de Succès

| KPI | Cible | Outil de mesure |
|---|---|---|
| Cold start | < 2.5s | `flutter run --profile` |
| Animations | 60 fps constant | Flutter DevTools |
| Taille APK release | < 25 MB | `flutter build apk --analyze-size` |
| Couverture tests | ≥ 70% | `flutter test --coverage` |
| Crashlytics crash-free | ≥ 99.5% | Firebase Console |
| Score accessibilité | ≥ 90 | Flutter Accessibility Checker |

---

## ✅ Checklist de Recette UI

### Vérifications visuelles
- [ ] Dark mode sur tous les écrans sans artefact
- [ ] Textes tronqués (overflow ellipsis) sur petits écrans 360px
- [ ] Images brisées → placeholder élégant affiché
- [ ] Polices Inter chargées (pas Roboto par défaut)
- [ ] Glassmorphisme visible sur les cartes ciblées
- [ ] Animations 60fps sur device réel (pas émulateur)

### Vérifications UX
- [ ] Bouton retour Android fonctionnel partout
- [ ] Keyboard dismiss sur tap hors champ
- [ ] Pull-to-refresh feedback visible
- [ ] SnackBars non bloquants, position bottom
- [ ] Dialogs de confirmation pour actions destructives
- [ ] États vides illustrés (Lottie) avec CTA suggéré

### Vérifications accessibilité
- [ ] Tous les boutons ont `Semantics` label
- [ ] Ratios de contraste ≥ 4.5:1 (WCAG AA)
- [ ] Taille minimum zones tactiles : 48×48px
- [ ] TalkBack lisible sur les éléments clés

---

*Plan de travail v1.0 · Mai 2025 · Projet : Event Admin App Flutter*  
*Document vivant — mise à jour à chaque fin de phase.*
