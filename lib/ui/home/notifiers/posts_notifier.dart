import 'package:couchsurfing_interview/configs/dependencies.dart';
import 'package:couchsurfing_interview/domain/models/feed_post/feed_post.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'posts_notifier.g.dart';

@riverpod
class FeedPostsNotifier extends _$FeedPostsNotifier {
  @override
  AsyncValue<List<FeedPost>> build() {
    _load();
    return AsyncValue.loading();
  }

  Future<void> _load() async {
    final postsRepo = ref.read(postsRepository);
    final usersRepo = ref.read(usersRepository);

    state = AsyncValue.loading();

    try {
      final usersCache = {};
      final posts = await postsRepo.lists();
      List<FeedPost> result = [];
      for (var post in posts) {
        if (!usersCache.containsKey(post.authorId)) {
          usersCache[post.authorId] = await usersRepo.get(post.authorId);
        }
        result.add(FeedPost(post: post, author: usersCache[post.authorId]));
      }
      state = AsyncValue.data(result);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
