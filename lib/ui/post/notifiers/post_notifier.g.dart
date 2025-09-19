// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PostNotifier)
const postProvider = PostNotifierFamily._();

final class PostNotifierProvider
    extends $NotifierProvider<PostNotifier, AsyncValue<Post>> {
  const PostNotifierProvider._({
    required PostNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'postProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$postNotifierHash();

  @override
  String toString() {
    return r'postProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PostNotifier create() => PostNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Post> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Post>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PostNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$postNotifierHash() => r'2c8fe632529ca93ae229ac3d639f4a5965c79327';

final class PostNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PostNotifier,
          AsyncValue<Post>,
          AsyncValue<Post>,
          AsyncValue<Post>,
          int
        > {
  const PostNotifierFamily._()
    : super(
        retry: null,
        name: r'postProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PostNotifierProvider call(int id) =>
      PostNotifierProvider._(argument: id, from: this);

  @override
  String toString() => r'postProvider';
}

abstract class _$PostNotifier extends $Notifier<AsyncValue<Post>> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  AsyncValue<Post> build(int id);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<Post>, AsyncValue<Post>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Post>, AsyncValue<Post>>,
              AsyncValue<Post>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
