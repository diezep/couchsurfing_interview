// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posts_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FeedPostsNotifier)
const feedPostsProvider = FeedPostsNotifierProvider._();

final class FeedPostsNotifierProvider
    extends $NotifierProvider<FeedPostsNotifier, AsyncValue<List<FeedPost>>> {
  const FeedPostsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedPostsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedPostsNotifierHash();

  @$internal
  @override
  FeedPostsNotifier create() => FeedPostsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<FeedPost>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<FeedPost>>>(value),
    );
  }
}

String _$feedPostsNotifierHash() => r'c4e8bdef3ced8a5025a96cbcf7988055899a1680';

abstract class _$FeedPostsNotifier
    extends $Notifier<AsyncValue<List<FeedPost>>> {
  AsyncValue<List<FeedPost>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<FeedPost>>, AsyncValue<List<FeedPost>>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<FeedPost>>,
                AsyncValue<List<FeedPost>>
              >,
              AsyncValue<List<FeedPost>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
