import 'package:shared_preferences/shared_preferences.dart';

class ReadStateStore {
  ReadStateStore(this._prefs);

  static const _key = 'read_notice_ids';

  final SharedPreferences _prefs;

  Set<String> readIds() => (_prefs.getStringList(_key) ?? const []).toSet();

  Future<void> addAll(Iterable<String> ids) async {
    final updated = readIds()..addAll(ids);
    await _prefs.setStringList(_key, updated.toList());
  }
}
