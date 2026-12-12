// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the fetched notices and the optimistic read updates.
/// Invalidating the provider refetches (Retry and pull to refresh).

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Holds the fetched notices and the optimistic read updates.
/// Invalidating the provider refetches (Retry and pull to refresh).
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<Notice>> {
  /// Holds the fetched notices and the optimistic read updates.
  /// Invalidating the provider refetches (Retry and pull to refresh).
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'6ef8c21e3acd5e0994f41b1cb745861d15ee878a';

/// Holds the fetched notices and the optimistic read updates.
/// Invalidating the provider refetches (Retry and pull to refresh).

abstract class _$NoticesController extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
