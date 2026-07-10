
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/config/dependency_injection.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'features/settings/providers/settings_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection (Hive databases)
  await setupDependencyInjection();
  
  runApp(
    const ProviderScope(
      child: CareSyncApp(),
    ),
  );
}

class CareSyncApp extends ConsumerWidget {
  const CareSyncApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return ScreenUtilInit(
      designSize: const Size(375, 812), // Standard mobile layout size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'CareSync',
          debugShowCheckedModeBanner: false,
          
          // Theme configurations
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settings.isDarkModeEnabled ? ThemeMode.dark : ThemeMode.light,
          
          // Routing configuration
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
