import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/l10n/locale_keys.g.dart';
import 'core/network/api_client.dart';
import 'core/network/constants/storage_constants.dart';
import 'core/network/service/hive_storage_service.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_mode_provider.dart';
import 'features/notices/data/mock_notices_api.dart';
import 'features/notices/data/notice_repository_impl.dart';
import 'features/notices/data/read_store.dart';
import 'features/notices/domain/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // Local storage for the read notices.
  final storage = HiveStorageService();
  await storage.init();
  await storage.openBox(StorageConstants.appBox);
  final readStore = ReadStore(storage);

  // Dio talks to the mock API only. No real server, no API keys.
  final apiClient = ApiClient();
  apiClient.dio.interceptors.add(MockNoticesApi(readStore));

  runApp(
    ProviderScope(
      // Riverpod 3 retries failed providers by itself. Turn that off so the
      // error state waits for the Retry button.
      retry: (retryCount, error) => null,
      overrides: [
        noticeRepositoryProvider.overrideWithValue(
          NoticeRepositoryImpl(apiClient, readStore),
        ),
      ],
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      onGenerateTitle: (_) => LocaleKeys.notices_title.tr(),
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: AppTheme.lightTheme(context.locale),
      darkTheme: AppTheme.darkTheme(context.locale),
      themeMode: ref.watch(appThemeModeProvider),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
