import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ten_minute_school/core/debug/debug_flags.dart';
import 'package:ten_minute_school/core/storage/shared_preferences_provider.dart';
import 'package:ten_minute_school/features/notices/data/mock_config.dart';
import 'package:ten_minute_school/features/notices/data/mock_notice_adapter.dart';
import 'package:ten_minute_school/features/notices/data/notice_repository_impl.dart';
import 'package:ten_minute_school/features/notices/data/read_state_store.dart';
import 'package:ten_minute_school/features/notices/domain/notice_repository.dart';

NoticeRepository buildNoticeRepository(Ref ref) {
  final flags = ref.read(debugFlagsProvider.notifier);
  final store = ReadStateStore(ref.read(sharedPreferencesProvider));

  final dio = Dio(BaseOptions(baseUrl: 'https://mock.noticeboard.local'))
    ..httpClientAdapter = MockNoticeAdapter(
      loadAsset: () => rootBundle.loadString('assets/mock/notices.json'),
      store: store,
      isOnline: () async {
        final results = await Connectivity().checkConnectivity();
        return !results.every((r) => r == ConnectivityResult.none);
      },
      consumeFailNextLoad: flags.consumeFailNextLoad,
      consumeFailNextSave: flags.consumeFailNextSave,
      isForceEmpty: () => ref.read(debugFlagsProvider).forceEmpty,
      latency: kMockLatency,
    );

  return NoticeRepositoryImpl(dio: dio, store: store);
}
