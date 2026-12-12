// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// All notices. Loading, error and data come from AsyncValue.
///
/// Commit 2 works on the sample notices with fake delays. Commit 3 swaps
/// `_load` and `_save` for the repository and the mock API.

@ProviderFor(Notices)
final noticesProvider = NoticesProvider._();

/// All notices. Loading, error and data come from AsyncValue.
///
/// Commit 2 works on the sample notices with fake delays. Commit 3 swaps
/// `_load` and `_save` for the repository and the mock API.
final class NoticesProvider
    extends $AsyncNotifierProvider<Notices, List<NoticeItem>> {
  /// All notices. Loading, error and data come from AsyncValue.
  ///
  /// Commit 2 works on the sample notices with fake delays. Commit 3 swaps
  /// `_load` and `_save` for the repository and the mock API.
  NoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesHash();

  @$internal
  @override
  Notices create() => Notices();
}

String _$noticesHash() => r'cb5d1979fcefba811796aa72dc0abd307e0e5284';

/// All notices. Loading, error and data come from AsyncValue.
///
/// Commit 2 works on the sample notices with fake delays. Commit 3 swaps
/// `_load` and `_save` for the repository and the mock API.

abstract class _$Notices extends $AsyncNotifier<List<NoticeItem>> {
  FutureOr<List<NoticeItem>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<NoticeItem>>, List<NoticeItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<NoticeItem>>, List<NoticeItem>>,
              AsyncValue<List<NoticeItem>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedStatus)
final selectedStatusProvider = SelectedStatusProvider._();

final class SelectedStatusProvider
    extends $NotifierProvider<SelectedStatus, StatusFilter> {
  SelectedStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedStatusHash();

  @$internal
  @override
  SelectedStatus create() => SelectedStatus();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StatusFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StatusFilter>(value),
    );
  }
}

String _$selectedStatusHash() => r'731edfe735b42efc366d8a2cc093fb12ffb6f207';

abstract class _$SelectedStatus extends $Notifier<StatusFilter> {
  StatusFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StatusFilter, StatusFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StatusFilter, StatusFilter>,
              StatusFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedCategory)
final selectedCategoryProvider = SelectedCategoryProvider._();

final class SelectedCategoryProvider
    extends $NotifierProvider<SelectedCategory, NoticeCategory?> {
  SelectedCategoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoryHash();

  @$internal
  @override
  SelectedCategory create() => SelectedCategory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeCategory? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeCategory?>(value),
    );
  }
}

String _$selectedCategoryHash() => r'2af701ef1451501839ca4341577195341f6db921';

abstract class _$SelectedCategory extends $Notifier<NoticeCategory?> {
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

@ProviderFor(unreadCount)
final unreadCountProvider = UnreadCountProvider._();

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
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

String _$unreadCountHash() => r'57ceedda6aa9261d99d9273d2eba5663f2e27e41';

/// The notices after the All / Unread and category filters.

@ProviderFor(visibleNotices)
final visibleNoticesProvider = VisibleNoticesProvider._();

/// The notices after the All / Unread and category filters.

final class VisibleNoticesProvider
    extends
        $FunctionalProvider<
          List<NoticeItem>,
          List<NoticeItem>,
          List<NoticeItem>
        >
    with $Provider<List<NoticeItem>> {
  /// The notices after the All / Unread and category filters.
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
  $ProviderElement<List<NoticeItem>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<NoticeItem> create(Ref ref) {
    return visibleNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NoticeItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NoticeItem>>(value),
    );
  }
}

String _$visibleNoticesHash() => r'd6e2a221aadd7ceb7ffa7b905cbca37c5e3af6d3';
