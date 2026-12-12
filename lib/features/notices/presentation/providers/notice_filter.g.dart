// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilterState)
final noticeFilterStateProvider = NoticeFilterStateProvider._();

final class NoticeFilterStateProvider
    extends $NotifierProvider<NoticeFilterState, NoticeFilter> {
  NoticeFilterStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterStateHash();

  @$internal
  @override
  NoticeFilterState create() => NoticeFilterState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterStateHash() => r'a079e4adc2f72614ce58e78b8f55131716189e3d';

abstract class _$NoticeFilterState extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// null means every category.

@ProviderFor(CategoryFilterState)
final categoryFilterStateProvider = CategoryFilterStateProvider._();

/// null means every category.
final class CategoryFilterStateProvider
    extends $NotifierProvider<CategoryFilterState, NoticeCategory?> {
  /// null means every category.
  CategoryFilterStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoryFilterStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoryFilterStateHash();

  @$internal
  @override
  CategoryFilterState create() => CategoryFilterState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeCategory? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeCategory?>(value),
    );
  }
}

String _$categoryFilterStateHash() =>
    r'0bde6fb989cc8a303cfc0f9ae789522ca37964ff';

/// null means every category.

abstract class _$CategoryFilterState extends $Notifier<NoticeCategory?> {
  NoticeCategory? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeCategory?, NoticeCategory?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeCategory?, NoticeCategory?>,
              NoticeCategory?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Derived from the same list the cards read, so the badge changes in the
/// same frame as a card.

@ProviderFor(unreadCount)
final unreadCountProvider = UnreadCountProvider._();

/// Derived from the same list the cards read, so the badge changes in the
/// same frame as a card.

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Derived from the same list the cards read, so the badge changes in the
  /// same frame as a card.
  UnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadCountHash() => r'bf6c6a97b1a4ce6aecc9eaeb83e0d609c7a83a1e';

/// Newest first, with the chosen filter applied on the device.

@ProviderFor(visibleNotices)
final visibleNoticesProvider = VisibleNoticesProvider._();

/// Newest first, with the chosen filter applied on the device.

final class VisibleNoticesProvider
    extends $FunctionalProvider<List<Notice>, List<Notice>, List<Notice>>
    with $Provider<List<Notice>> {
  /// Newest first, with the chosen filter applied on the device.
  VisibleNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleNoticesHash();

  @$internal
  @override
  $ProviderElement<List<Notice>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Notice> create(Ref ref) {
    return visibleNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Notice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Notice>>(value),
    );
  }
}

String _$visibleNoticesHash() => r'a9fff416bddb8bfb7b642cb5207e8775755e4788';
