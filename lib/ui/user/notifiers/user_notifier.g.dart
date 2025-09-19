// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserProfileNotifier)
const userProfileProvider = UserProfileNotifierFamily._();

final class UserProfileNotifierProvider
    extends $NotifierProvider<UserProfileNotifier, AsyncValue<UserProfile>> {
  const UserProfileNotifierProvider._({
    required UserProfileNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userProfileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userProfileNotifierHash();

  @override
  String toString() {
    return r'userProfileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserProfileNotifier create() => UserProfileNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<UserProfile> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<UserProfile>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UserProfileNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userProfileNotifierHash() =>
    r'0e1a971daf12e57fd54d4c2b30b9b8b0567186c4';

final class UserProfileNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          UserProfileNotifier,
          AsyncValue<UserProfile>,
          AsyncValue<UserProfile>,
          AsyncValue<UserProfile>,
          String
        > {
  const UserProfileNotifierFamily._()
    : super(
        retry: null,
        name: r'userProfileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserProfileNotifierProvider call(String username) =>
      UserProfileNotifierProvider._(argument: username, from: this);

  @override
  String toString() => r'userProfileProvider';
}

abstract class _$UserProfileNotifier
    extends $Notifier<AsyncValue<UserProfile>> {
  late final _$args = ref.$arg as String;
  String get username => _$args;

  AsyncValue<UserProfile> build(String username);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref as $Ref<AsyncValue<UserProfile>, AsyncValue<UserProfile>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<UserProfile>, AsyncValue<UserProfile>>,
              AsyncValue<UserProfile>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
