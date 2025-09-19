import 'package:couchsurfing_interview/configs/dependencies.dart';
import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'posts_notifier.g.dart';

@riverpod
class PostsNotifier extends _$PostsNotifier {
  @override
  AsyncValue<List<Post>> build() {
    _load();
    return AsyncValue.loading();
  }

  Future<void> _load() async {
    final repository = ref.read(postsRepository);
    state = AsyncValue.loading();

    try {
      final posts = await repository.lists();
      state = AsyncValue.data(posts);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
