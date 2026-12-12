// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_ui_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExpandedNotices)
final expandedNoticesProvider = ExpandedNoticesProvider._();

final class ExpandedNoticesProvider
    extends $NotifierProvider<ExpandedNotices, Set<String>> {
  ExpandedNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedNoticesHash();

  @$internal
  @override
  ExpandedNotices create() => ExpandedNotices();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$expandedNoticesHash() => r'ee48d059e72c1d516ef628ee33acd45ec4dce112';

abstract class _$ExpandedNotices extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(RecentlyRead)
final recentlyReadProvider = RecentlyReadProvider._();

final class RecentlyReadProvider
    extends $NotifierProvider<RecentlyRead, Set<String>> {
  RecentlyReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentlyReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentlyReadHash();

  @$internal
  @override
  RecentlyRead create() => RecentlyRead();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$recentlyReadHash() => r'bb45b58c77409bd4f2e731641050c902abb221e4';

abstract class _$RecentlyRead extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(MarkAllInFlight)
final markAllInFlightProvider = MarkAllInFlightProvider._();

final class MarkAllInFlightProvider
    extends $NotifierProvider<MarkAllInFlight, bool> {
  MarkAllInFlightProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllInFlightProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllInFlightHash();

  @$internal
  @override
  MarkAllInFlight create() => MarkAllInFlight();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$markAllInFlightHash() => r'043cf9586672a792c0d88cfeb5377e13f31d6c6e';

abstract class _$MarkAllInFlight extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SaveFailure)
final saveFailureProvider = SaveFailureProvider._();

final class SaveFailureProvider
    extends $NotifierProvider<SaveFailure, SaveFailureEvent?> {
  SaveFailureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveFailureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveFailureHash();

  @$internal
  @override
  SaveFailure create() => SaveFailure();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveFailureEvent? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveFailureEvent?>(value),
    );
  }
}

String _$saveFailureHash() => r'650e0bba1621fb2c1f1c456d93e05f27ec7d3ba4';

abstract class _$SaveFailure extends $Notifier<SaveFailureEvent?> {
  SaveFailureEvent? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SaveFailureEvent?, SaveFailureEvent?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaveFailureEvent?, SaveFailureEvent?>,
              SaveFailureEvent?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
