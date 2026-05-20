# Plan de Travail Frontend Flutter

## Application Mobile Administrateur - Plateforme de Gestion d'Événements

| Information | Détail |
|---|---|
| Projet | Event Admin App |
| Périmètre | Frontend mobile Flutter uniquement |
| Plateformes | Android prioritaire, iOS en phase 2 |
| Document | Plan de travail frontend |
| Version | 1.0 |
| Date | Mai 2026 |
| Statut | Prêt pour lancement développement |

---

## 1. Objectif du Frontend

L'objectif est de construire une application mobile administrateur moderne, professionnelle et rapide, capable de donner une vision claire de l'activité événementielle en temps réel.

Le frontend doit permettre à l'administrateur de consulter ses statistiques, suivre les événements, contrôler la présence, recevoir les notifications importantes et gérer son profil depuis une interface mobile fluide, lisible et élégante.

### Principes clés

- Interface premium, sobre et opérationnelle.
- Navigation rapide avec accès direct aux données importantes.
- Dark mode complet dès la première version.
- Animations utiles, discrètes et performantes.
- Images événementielles réelles avec fallback propre.
- États UI complets : chargement, succès, erreur, vide, hors-ligne.
- Design responsive pour smartphones et tablettes.
- Accessibilité prise en compte sur tous les éléments interactifs.

---

## 2. Stack Frontend Retenue

Les versions exactes seront fixées avec les dernières versions compatibles avec le SDK Flutter installé. Flutter n'est pas encore disponible dans le PATH local, donc les versions doivent être validées après installation de Flutter.

### Framework et architecture

| Besoin | Technologie | Rôle |
|---|---|---|
| Framework | Flutter | UI mobile cross-platform |
| Langage | Dart | Logique frontend et widgets |
| Architecture | Clean Architecture | Séparation UI, application, domaine, data |
| State management | `flutter_riverpod` | État réactif, testable, adapté aux appels async |
| Navigation | `go_router` | Routing déclaratif, guards auth, deep links |
| Modèles | `freezed`, `json_serializable` | Modèles immutables et sérialisation JSON |

### UI moderne et animations

| Package | Utilisation |
|---|---|
| `flex_color_scheme` | Thème Material 3 avancé, light/dark cohérent |
| `google_fonts` | Police Inter avec fallback Roboto |
| `flutter_animate` | Micro-animations déclaratives |
| `animations` | Transitions Material Motion entre écrans |
| `skeletonizer` | Skeleton loaders à partir du vrai layout |
| `lottie` | Illustrations animées pour états vides, erreurs et succès |
| `gap` | Espacements propres et lisibles |

### Données, cache et réseau

| Package | Utilisation |
|---|---|
| `dio` | Client HTTP, intercepteurs JWT, retries, timeouts |
| `flutter_secure_storage` | Stockage sécurisé des tokens |
| `drift` | Cache local structuré, requêtes typées, mode hors-ligne |
| `shared_preferences` | Préférences simples non sensibles |
| `connectivity_plus` | Détection réseau et mode hors-ligne |

### Médias, graphiques et temps réel

| Package | Utilisation |
|---|---|
| `cached_network_image` | Images événement/avatar avec cache, placeholder, error widget |
| `flutter_svg` | Logos, pictogrammes et illustrations vectorielles |
| `fl_chart` | Graphiques dashboard et statistiques événement |
| `socket_io_client` | Présence en temps réel via WebSocket |

### Notifications et permissions

| Package | Utilisation |
|---|---|
| `firebase_messaging` | Notifications push FCM |
| `flutter_local_notifications` | Notifications locales en foreground |
| `permission_handler` | Permissions notification et système |
| `local_auth` | Biométrie et verrouillage applicatif |

---

## 3. Direction Design

Le design doit être celui d'un outil d'administration mobile : clair, dense, fiable et agréable à utiliser plusieurs fois par jour.

L'application ne doit pas ressembler à une landing page. Le premier écran après connexion doit être le dashboard réel, avec les métriques et les événements importants visibles immédiatement.

### Style visuel

- Material 3 personnalisé.
- Cartes compactes, lisibles, avec hiérarchie nette.
- Couleurs modernes : marine, bleu, teal, ambre, corail et gris neutres.
- Effets glassmorphism utilisés uniquement sur les zones premium : login, header dashboard, cartes live.
- Images événementielles en couverture avec overlay gradient léger pour garantir la lisibilité.
- Icônes sobres et cohérentes, préférer `IconData` Flutter ou SVG contrôlés.

### Ton UX

- Interface rapide et professionnelle.
- Messages courts, humains, sans code technique.
- Feedback immédiat sur chaque action.
- Animations discrètes : elles guident l'attention sans ralentir l'usage.
- Aucune action destructive sans confirmation.

---

## 4. Design System

### Palette claire

| Token | Couleur | Usage |
|---|---|---|
| `primary` | `#16324F` | Navigation, AppBar, CTA principal |
| `secondary` | `#2563A8` | Actions secondaires, filtres actifs |
| `accent` | `#14B8A6` | Highlights, données positives, focus |
| `success` | `#15803D` | Présence, check-in, succès |
| `warning` | `#B45309` | Capacité élevée, attention |
| `danger` | `#B91C1C` | Erreur, annulation, critique |
| `info` | `#2563EB` | Information, statut en cours |
| `background` | `#F6F8FB` | Fond général |
| `surface` | `#FFFFFF` | Cartes et panneaux |
| `surfaceMuted` | `#EEF2F7` | Zones secondaires |
| `textPrimary` | `#111827` | Titres et texte principal |
| `textSecondary` | `#64748B` | Labels, descriptions |
| `border` | `#D8E0EA` | Séparateurs |

### Palette sombre

| Token | Couleur | Usage |
|---|---|---|
| `primary` | `#7CB7F2` | CTA et éléments actifs |
| `secondary` | `#60A5FA` | Navigation secondaire |
| `accent` | `#2DD4BF` | Highlights et focus |
| `success` | `#4ADE80` | Présence, check-in, succès |
| `warning` | `#FBBF24` | Alertes légères |
| `danger` | `#FB7185` | Erreurs |
| `info` | `#93C5FD` | Informations |
| `background` | `#0B1220` | Fond général sombre |
| `surface` | `#121A2A` | Cartes |
| `surfaceMuted` | `#1C2638` | Zones secondaires |
| `textPrimary` | `#F8FAFC` | Titres et texte principal |
| `textSecondary` | `#A8B3C7` | Labels, descriptions |
| `border` | `#2E3A4F` | Séparateurs |

### Typographie

| Style | Taille | Poids | Usage |
|---|---:|---:|---|
| Display | 28 | 700 | Titre dashboard ou écran majeur |
| Heading | 22 | 700 | Titre de section |
| Title | 18 | 600 | Titre de carte |
| Body | 14 | 400 | Texte standard |
| Body small | 13 | 400 | Descriptions |
| Label | 12 | 600 | Badges, filtres, boutons compacts |
| Metric | 26 | 700 | Chiffres clés |

### Spacing et formes

| Élément | Valeur |
|---|---|
| Grille spacing | 4, 8, 12, 16, 20, 24, 32 |
| Rayon cartes | 12 px |
| Rayon boutons | 10 px |
| Rayon chips | 24 px |
| Zone tactile minimale | 48 x 48 px |
| Ombres light | Très légères, froides, non décoratives |
| Ombres dark | Préférer bordures et surfaces contrastées |

### Composants réutilisables

| Composant | Description |
|---|---|
| `AppScaffold` | Structure commune avec safe area, fond, gestion offline |
| `AppTopBar` | En-tête responsive avec titre, actions, avatar |
| `AppBottomNavigation` | 4 onglets avec badges dynamiques |
| `StatCard` | Carte métrique avec tendance et count-up |
| `EventCard` | Carte événement avec image, statut, progression capacité |
| `ParticipantCard` | Fiche participant avec avatar, statut et actions rapides |
| `NotificationTile` | Notification lisible, badge lu/non lu, action au tap |
| `StatusBadge` | Badge coloré pour live, passé, à venir, brouillon |
| `LiveBadge` | Indicateur animé connecté/déconnecté |
| `OfflineBanner` | Bandeau réseau avec dernière synchronisation |
| `EmptyState` | Illustration Lottie, message et action utile |
| `ErrorState` | Erreur humaine avec bouton réessayer |
| `SkeletonView` | Chargement avec `skeletonizer` |
| `ConfirmDialog` | Confirmation des actions sensibles |

---

## 5. Architecture Frontend

L'architecture suit une séparation par feature. Chaque module contient ses écrans, providers, modèles et services.

```text
lib/
  core/
    config/
      env.dart
      api_constants.dart
    theme/
      app_theme.dart
      app_colors.dart
      app_spacing.dart
      app_typography.dart
    network/
      dio_client.dart
      auth_interceptor.dart
      api_exception.dart
    router/
      app_router.dart
      route_names.dart
    storage/
      secure_storage_service.dart
      local_database.dart
    utils/
      validators.dart
      formatters.dart

  features/
    auth/
      presentation/
      application/
      data/
      domain/
    dashboard/
      presentation/
      application/
      data/
      domain/
    events/
      presentation/
      application/
      data/
      domain/
    participants/
      presentation/
      application/
      data/
      domain/
    attendance/
      presentation/
      application/
      data/
      domain/
    notifications/
      presentation/
      application/
      data/
      domain/
    profile/
      presentation/
      application/
      data/
      domain/

  shared/
    widgets/
    models/
    extensions/
    assets/
```

### Règles d'architecture

- Les widgets ne contiennent pas de logique métier.
- Les appels API passent par les services data.
- Les providers Riverpod exposent les états à l'UI.
- Les modèles sont immutables.
- Le cache local est isolé dans une couche storage.
- Les tokens sensibles restent uniquement dans `flutter_secure_storage`.
- Les préférences non sensibles utilisent `shared_preferences`.

---

## 6. Écrans à Développer

### 6.1 Splash Screen

Objectif : vérifier la session et afficher une première impression soignée.

Contenu :
- Logo centré.
- Fond gradient sobre basé sur `primary`.
- Animation légère fade + scale.
- Vérification token.
- Redirection vers Login ou Dashboard.

États :
- Chargement session.
- Session valide.
- Session expirée.
- Erreur réseau non bloquante avec fallback login.

### 6.2 Login Screen

Objectif : connexion rapide, sécurisée et professionnelle.

Contenu :
- Logo et nom de l'application.
- Champ email.
- Champ mot de passe avec visibilité.
- Bouton "Se connecter".
- Lien "Mot de passe oublié ?".
- Feedback erreur clair.

Design :
- Formulaire dans une carte premium.
- Fond avec gradient discret.
- Animation d'entrée du formulaire.
- Bouton avec état loading.
- Shake léger en cas d'erreur de validation.

### 6.3 Dashboard

Objectif : afficher en priorité les informations opérationnelles.

Contenu :
- Salutation administrateur.
- Date du jour.
- Avatar.
- 4 cartes statistiques : inscrits, présents, taux de présence, événements à venir.
- Graphique inscriptions 7j/30j/90j.
- Événements en cours.
- Prochains événements.
- Pull-to-refresh.

Design :
- Layout vertical en `CustomScrollView`.
- Cartes compactes en grille.
- Graphiques propres et lisibles.
- Section live visuellement distincte.
- Bandeau offline si données en cache.

### 6.4 Liste des Événements

Objectif : permettre de trouver un événement rapidement.

Contenu :
- Filtres : tous, à venir, en cours, passés, brouillons.
- Recherche avec debounce.
- Tri : date, inscrits, taux de remplissage.
- Infinite scroll.
- Cartes avec image, titre, date, lieu, capacité, statut.

Design :
- Image 16:9 ou thumbnail fixe.
- Progression capacité animée.
- Badge statut coloré.
- Placeholder image élégant.
- Skeleton sur chargement initial.

### 6.5 Détail Événement

Objectif : centraliser toutes les informations d'un événement.

Contenu :
- Header image avec `SliverAppBar`.
- Informations principales : date, lieu, catégorie, description.
- Métriques événement.
- Onglets : Participants, Présence, Statistiques.
- Accès rapide aux actions disponibles.

Design :
- Image hero avec overlay.
- Titre lisible au scroll.
- Onglets persistants.
- Chargement indépendant par onglet.

### 6.6 Participants

Objectif : consulter les inscrits et leur statut.

Contenu :
- Filtres : tous, présents, absents, non scannés.
- Recherche locale par nom ou email.
- Liste paginée.
- Fiche participant avec avatar, email, téléphone, statut.
- Actions rapides : appeler, envoyer email.

Design :
- Cards compactes.
- Avatar initiales si pas d'image.
- Couleur statut immédiatement identifiable.
- Bottom sheet pour actions secondaires.

### 6.7 Présence Live

Objectif : suivre les entrées et sorties en temps réel.

Contenu :
- Statut WebSocket connecté/déconnecté.
- Compteurs : présents, entrées, sorties, taux.
- Flux des 20 derniers scans.
- Reconnexion automatique.
- Fallback polling si WebSocket instable.

Design :
- Compteurs animés.
- Badge live visible.
- Animation slide-in pour nouveau scan.
- Signal clair si données non temps réel.

### 6.8 Notifications

Objectif : gérer les alertes importantes de la plateforme.

Contenu :
- Liste groupée par date.
- Statut lu/non lu.
- Marquer comme lu.
- Tout marquer comme lu.
- Navigation au tap selon type de notification.

Design :
- Dot non lu.
- Fond légèrement teinté pour non lu.
- Swipe action pour marquer comme lu.
- Badge dans la navigation principale.

### 6.9 Profil et Paramètres

Objectif : configurer l'expérience administrateur.

Contenu :
- Photo, nom, email, rôle.
- Statistiques personnelles.
- Préférences notifications.
- Thème : clair, sombre, système.
- Langue : français, anglais.
- Biométrie.
- Vider le cache.
- Déconnexion.

Design :
- Sections lisibles.
- Switches adaptatifs.
- Dialog de confirmation pour cache et logout.
- Transition fluide lors du changement de thème.

---

## 7. Stratégie Images et Assets

### Images

- Utiliser `cached_network_image` pour toutes les images réseau.
- Toujours prévoir un placeholder.
- Toujours prévoir un error widget.
- Utiliser `BoxFit.cover` avec cadrage stable.
- Ajouter un overlay uniquement quand du texte est posé sur l'image.
- Ne pas utiliser d'image sombre ou trop floue si elle doit aider l'administrateur à reconnaître l'événement.

### Assets à préparer

| Asset | Format | Usage |
|---|---|---|
| `logo.svg` | SVG | Splash, login, appbar |
| `logo_light.svg` | SVG | Logo sur fond sombre |
| `placeholder_event.png` | PNG/WebP | Événement sans image |
| `placeholder_avatar.png` | PNG/WebP | Avatar fallback |
| `empty_events.json` | Lottie | Aucun événement |
| `empty_notifications.json` | Lottie | Aucune notification |
| `network_error.json` | Lottie | Erreur réseau |
| `success_check.json` | Lottie | Action réussie |
| `Inter-Regular.ttf` | TTF | Police principale |
| `Inter-Medium.ttf` | TTF | Police principale |
| `Inter-SemiBold.ttf` | TTF | Police principale |
| `Inter-Bold.ttf` | TTF | Police principale |

---

## 8. Stratégie d'Animation

Les animations doivent améliorer la compréhension, pas ralentir le travail.

### Animations principales

| Type | Durée | Exemple |
|---|---:|---|
| Micro interaction | 100-150 ms | Tap, focus, ripple |
| Apparition composant | 200-300 ms | Carte, filtre, badge |
| Transition écran | 300-450 ms | Login vers Dashboard, liste vers détail |
| Graphique | 700-1000 ms | Courbe qui se dessine |
| Live loop | 1000-1600 ms | Badge live, shimmer |

### Règles

- Respecter `MediaQuery.disableAnimations`.
- Ne pas animer les listes trop longues sans virtualisation.
- Utiliser `RepaintBoundary` autour des graphiques et animations complexes.
- Garder les animations à 60 fps sur appareil réel Android.
- Préférer `flutter_animate` pour les effets simples et lisibles.

---

## 9. Dark Mode

Le dark mode est prévu dès la phase design, pas ajouté à la fin.

### Comportement

- Mode par défaut : système.
- Choix utilisateur : clair, sombre, système.
- Persistance dans `shared_preferences`.
- Transition avec `AnimatedTheme`.
- Contraste minimum WCAG AA.
- Graphiques adaptés avec grilles et labels lisibles.
- Images identiques, mais overlays ajustés selon le thème.

### Points à contrôler

- Textes sur images.
- Badges danger/success/warning en dark mode.
- États désactivés.
- Skeleton loaders.
- Bottom navigation.
- Dialogs et bottom sheets.

---

## 10. Gestion des États UI

Chaque écran doit gérer les états suivants.

| État | UI attendue |
|---|---|
| Initial loading | Skeleton aligné au vrai layout |
| Success | Données affichées normalement |
| Empty | Illustration, message utile, action possible |
| Network error | Message humain et bouton réessayer |
| Offline with cache | Données cachées avec bandeau dernière mise à jour |
| Offline without cache | État vide explicatif |
| Unauthorized | Déconnexion propre et retour Login |
| Refreshing | Pull-to-refresh visible sans remplacer tout l'écran |

---

## 11. Plan de Développement

### Phase 0 - Préparation environnement (1 jour)

- Installer Flutter SDK stable.
- Ajouter Flutter au PATH.
- Vérifier Android Studio, SDK Android, émulateur ou device réel.
- Exécuter `flutter doctor`.
- Valider la version Dart.
- Préparer Firebase si les notifications sont incluses en v1.

Livrable : environnement prêt et validé.

### Phase 1 - Setup projet et architecture (3 à 4 jours)

- Créer le projet Flutter.
- Configurer `pubspec.yaml`.
- Mettre en place la structure Clean Architecture.
- Configurer Riverpod.
- Configurer go_router.
- Créer le thème light/dark avec `flex_color_scheme`.
- Ajouter les assets de base.
- Créer les widgets partagés de fondation.

Livrable : application qui démarre avec thème, routing et structure propre.

### Phase 2 - Design system et composants partagés (4 à 5 jours)

- Implémenter couleurs, typographie, spacing.
- Créer `AppScaffold`, `AppTopBar`, `AppBottomNavigation`.
- Créer `StatCard`, `EventCard`, `StatusBadge`, `LiveBadge`.
- Créer `SkeletonView`, `EmptyState`, `ErrorState`.
- Créer composants de formulaire.
- Créer dialogs et bottom sheets.
- Tester light/dark sur composants.

Livrable : bibliothèque UI prête pour les écrans.

### Phase 3 - Authentification et navigation (4 à 5 jours)

- Splash Screen.
- Login Screen.
- Validation formulaire.
- Auth provider Riverpod.
- Stockage sécurisé tokens.
- Intercepteur Dio avec JWT.
- Guard auth go_router.
- Bottom navigation principale.
- Logout.

Livrable : parcours login/logout fonctionnel avec navigation protégée.

### Phase 4 - Dashboard (5 à 6 jours)

- Layout dashboard responsive.
- Cartes statistiques.
- Graphique inscriptions avec `fl_chart`.
- Section événements en cours.
- Section prochains événements.
- Pull-to-refresh.
- Cache local.
- États loading, error, empty, offline.

Livrable : dashboard complet, animé et connecté aux services.

### Phase 5 - Module Événements (6 à 7 jours)

- Liste événements avec filtres.
- Recherche avec debounce.
- Infinite scroll.
- Tri.
- Détail événement avec `SliverAppBar`.
- Onglets participants, présence, statistiques.
- Graphiques événement.
- Hero image entre liste et détail.

Livrable : consultation événements complète.

### Phase 6 - Participants et Présence Live (5 à 6 jours)

- Liste participants.
- Filtres statut.
- Recherche locale.
- Actions email/téléphone.
- Écran présence live.
- Connexion WebSocket.
- Reconnexion automatique.
- Fallback polling.
- Flux scans animé.

Livrable : suivi participants et présence temps réel.

### Phase 7 - Notifications (4 à 5 jours)

- Initialisation FCM.
- Permission notification.
- Enregistrement token FCM.
- Notifications foreground via local notifications.
- Historique notifications.
- Marquer lu / tout marquer lu.
- Navigation au tap notification.
- Badge non lu dans navigation.

Livrable : notifications push et historique utilisables.

### Phase 8 - Profil, paramètres et sécurité (4 à 5 jours)

- Profil administrateur.
- Paramètres notifications.
- Switch thème clair/sombre/système.
- Langue français/anglais.
- Biométrie.
- Verrouillage après inactivité.
- Vider cache.
- Déconnexion avec confirmation.

Livrable : profil complet et préférences persistées.

### Phase 9 - Polish, tests et livraison (5 à 6 jours)

- Audit responsive smartphone/tablette.
- Audit dark mode.
- Audit accessibilité.
- Optimisation performance.
- Tests unitaires providers.
- Tests widgets composants partagés.
- Tests parcours critiques.
- Build APK debug.
- Build APK release.
- Build AAB.
- Documentation README.

Livrable : version frontend prête pour recette.

---

## 12. Checklist de Recette Frontend

### Design et responsive

- [ ] Tous les écrans sont lisibles sur largeur 360 px.
- [ ] Tous les écrans sont adaptés tablette.
- [ ] Aucun texte important ne déborde.
- [ ] Les images ont un placeholder.
- [ ] Les images en erreur affichent un fallback propre.
- [ ] Les couleurs respectent le design system.
- [ ] Les cartes restent compactes et scannables.

### Dark mode

- [ ] Dark mode complet sur tous les écrans.
- [ ] Contrastes suffisants.
- [ ] Graphiques lisibles.
- [ ] Skeleton loaders adaptés.
- [ ] Badges et statuts visibles.
- [ ] Dialogs et bottom sheets cohérents.

### UX

- [ ] Pull-to-refresh fonctionne.
- [ ] Bouton retour Android fonctionne.
- [ ] Les actions ont un feedback immédiat.
- [ ] Les actions destructives demandent confirmation.
- [ ] Les erreurs sont humaines et compréhensibles.
- [ ] Les états vides proposent une action utile.

### Performance

- [ ] Scroll fluide à 60 fps sur device réel.
- [ ] Images mises en cache.
- [ ] Graphiques isolés avec `RepaintBoundary` si nécessaire.
- [ ] Pas de rebuild excessif sur providers.
- [ ] APK release optimisé.

### Accessibilité

- [ ] Zones tactiles minimum 48 x 48 px.
- [ ] Labels sémantiques sur boutons et icônes.
- [ ] Formulaires utilisables avec lecteur d'écran.
- [ ] Messages d'erreur associés aux champs.
- [ ] Contraste minimum WCAG AA.

---

## 13. Commandes Essentielles

```bash
# Vérifier l'installation Flutter
flutter doctor

# Créer le projet
flutter create event_admin_app --org com.monentreprise.events

# Installer les dépendances
flutter pub get

# Générer le code Riverpod, Freezed, JSON et Drift
dart run build_runner build --delete-conflicting-outputs

# Lancer l'application
flutter run

# Analyse statique
flutter analyze

# Tests
flutter test
flutter test --coverage

# Build Android debug
flutter build apk --debug

# Build Android release APK
flutter build apk --release --obfuscate --split-debug-info=build/symbols

# Build Android App Bundle
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols

# Analyse taille application
flutter build apk --analyze-size
```

---

## 14. Critères de Succès

| Critère | Cible |
|---|---|
| Cold start | < 2,5 secondes |
| Navigation écran | < 300 ms ressenti |
| Scroll | 60 fps sur device réel |
| Chargement dashboard 4G | < 2 secondes si API disponible |
| Couverture providers | >= 70 % |
| Crash-free sessions | >= 99,5 % après intégration Crashlytics |
| Accessibilité | Toutes les actions principales lisibles par TalkBack/VoiceOver |

---

## 15. Références Techniques

Packages consultés et retenus :

- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod)
- [go_router](https://pub.dev/packages/go_router)
- [dio](https://pub.dev/packages/dio)
- [flex_color_scheme](https://pub.dev/packages/flex_color_scheme)
- [skeletonizer](https://pub.dev/packages/skeletonizer)
- [flutter_animate](https://pub.dev/packages/flutter_animate)
- [lottie](https://pub.dev/packages/lottie)
- [fl_chart](https://pub.dev/packages/fl_chart)
- [cached_network_image](https://pub.dev/packages/cached_network_image)
- [firebase_messaging](https://pub.dev/packages/firebase_messaging)
- [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications)
- [drift](https://pub.dev/packages/drift)

---

## 16. Hypothèses et Limites

- Le document reste centré sur le frontend mobile Flutter.
- Le backend Node.js et le back-office web ne sont pas inclus dans ce plan.
- Le scan QR code reste hors périmètre.
- Les versions exactes des packages seront verrouillées après installation du SDK Flutter.
- Les endpoints API suivront le cahier des charges fourni.
- Les données sensibles ne seront jamais stockées dans `shared_preferences`.
- Le fichier existant `plan_de_travail.md` est conservé.

---

## 17. Résultat Attendu

À la fin de ce plan, l'équipe doit disposer d'un frontend Flutter professionnel, moderne, maintenable et prêt pour la recette client.

L'application doit donner une impression de fiabilité immédiate : dashboard clair, navigation rapide, dark mode propre, images bien gérées, animations fluides et états d'erreur maîtrisés.
