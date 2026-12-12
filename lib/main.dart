import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ten_minute_school/app.dart';
import 'package:ten_minute_school/core/storage/shared_preferences_provider.dart';
import 'package:ten_minute_school/features/notices/data/notice_data_wiring.dart';
import 'package:ten_minute_school/features/notices/domain/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        retry: (retryCount, error) => null,
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWith(buildNoticeRepository),
        ],
        child: const App(),
      ),
    ),
  );
}
