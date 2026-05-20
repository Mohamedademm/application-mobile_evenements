import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'core/network/dio_client.dart';
import 'core/router/app_router.dart';
import 'core/storage/cache_service.dart';
import 'core/theme/app_theme.dart';
import 'features/profile/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialiser le cache local (Hive)
  await Hive.initFlutter();
  await CacheService.init();
  // TODO: Register Hive adapters here

  // 2. Initialiser le stockage sécurisé
  const secureStorage = FlutterSecureStorage();

  // 3. Initialiser le client HTTP
  DioClient.instance.init(secureStorage: secureStorage);

  // 4. Configurer la localisation (FR par défaut)
  Intl.defaultLocale = 'fr_FR';
  await initializeDateFormatting('fr_FR', null);

  // Lancement de l'application enveloppée dans un ProviderScope (Riverpod)
  runApp(
    const ProviderScope(
      child: EventAdminApp(),
    ),
  );
}

class EventAdminApp extends ConsumerWidget {
  const EventAdminApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch router
    final router = ref.watch(routerProvider);
    
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Event Admin',
      debugShowCheckedModeBanner: false,
      
      // Thème
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      
      // Router
      routerConfig: router,
    );
  }
}
