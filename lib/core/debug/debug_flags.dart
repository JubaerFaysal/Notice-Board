import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_flags.freezed.dart';
part 'debug_flags.g.dart';

@freezed
abstract class DebugFlagsState with _$DebugFlagsState {
  const factory DebugFlagsState({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool forceEmpty,
  }) = _DebugFlagsState;
}

@Riverpod(keepAlive: true)
class DebugFlags extends _$DebugFlags {
  @override
  DebugFlagsState build() => const DebugFlagsState();

  void setFailNextLoad(bool value) =>
      state = state.copyWith(failNextLoad: value);
  void setFailNextSave(bool value) =>
      state = state.copyWith(failNextSave: value);
  void setForceEmpty(bool value) => state = state.copyWith(forceEmpty: value);

  bool consumeFailNextLoad() {
    final wasSet = state.failNextLoad;
    if (wasSet) state = state.copyWith(failNextLoad: false);
    return wasSet;
  }

  bool consumeFailNextSave() {
    final wasSet = state.failNextSave;
    if (wasSet) state = state.copyWith(failNextSave: false);
    return wasSet;
  }
}
