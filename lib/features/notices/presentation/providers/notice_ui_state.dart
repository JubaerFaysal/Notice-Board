import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_ui_state.g.dart';

@riverpod
class ExpandedNotices extends _$ExpandedNotices {
  @override
  Set<String> build() => const {};

  void toggle(String id) =>
      state = state.contains(id) ? ({...state}..remove(id)) : {...state, id};
}

@riverpod
class RecentlyRead extends _$RecentlyRead {
  @override
  Set<String> build() => const {};

  void add(String id) => state = {...state, id};

  void clear() {
    if (state.isNotEmpty) state = const {};
  }
}

@riverpod
class MarkAllInFlight extends _$MarkAllInFlight {
  @override
  bool build() => false;

  void set(bool value) => state = value;
}

@immutable
class SaveFailureEvent {
  const SaveFailureEvent({required this.forAll, required this.retry});

  final bool forAll;
  final VoidCallback retry;
}

@riverpod
class SaveFailure extends _$SaveFailure {
  @override
  SaveFailureEvent? build() => null;

  void emit(SaveFailureEvent event) => state = event;
}
