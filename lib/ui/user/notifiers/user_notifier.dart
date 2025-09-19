import 'package:couchsurfing_interview/configs/dependencies.dart';
import 'package:couchsurfing_interview/domain/models/profile_user/profile_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_notifier.g.dart';

@riverpod
class UserProfileNotifier extends _$UserProfileNotifier {
  @override
  AsyncValue<UserProfile> build(String username) {
    _load(username);
    return AsyncValue.loading();
  }

  Future<void> _load(String username) async {
    final usersRepo = ref.read(usersRepository);
    final postsRepo = ref.read(postsRepository);
    state = AsyncValue.loading();

    try {
      final user = await usersRepo.getByUsername(username);
      final posts = await postsRepo.byAuthorId(user.id);
      state = AsyncValue.data(UserProfile(posts: posts, user: user));
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
