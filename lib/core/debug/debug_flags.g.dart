// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Debug switches for demoing the error, rollback and empty states.
/// The two "fail" flags are one-shot: reading them clears them.

@ProviderFor(DebugFlags)
final debugFlagsProvider = DebugFlagsProvider._();

/// Debug switches for demoing the error, rollback and empty states.
/// The two "fail" flags are one-shot: reading them clears them.
final class DebugFlagsProvider
    extends $NotifierProvider<DebugFlags, DebugFlagsState> {
  /// Debug switches for demoing the error, rollback and empty states.
  /// The two "fail" flags are one-shot: reading them clears them.
  DebugFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFlagsHash();

  @$internal
  @override
  DebugFlags create() => DebugFlags();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlagsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlagsState>(value),
    );
  }
}

String _$debugFlagsHash() => r'073c5237081a6a47e59601dc5064ceb1aae97c57';

/// Debug switches for demoing the error, rollback and empty states.
/// The two "fail" flags are one-shot: reading them clears them.

abstract class _$DebugFlags extends $Notifier<DebugFlagsState> {
  DebugFlagsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFlagsState, DebugFlagsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFlagsState, DebugFlagsState>,
              DebugFlagsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
