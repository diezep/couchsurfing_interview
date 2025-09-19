import 'package:couchsurfing_interview/configs/dependencies.dart';
import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_notifier.g.dart';

@riverpod
class PostNotifier extends _$PostNotifier {
  @override
  AsyncValue<Post> build(int id) {
    _load(id);
    return AsyncValue.loading();
  }

  Future<void> _load(int id) async {
    final repository = ref.read(postsRepository);
    state = AsyncValue.loading();

    try {
      final post = await repository.getById(id);
      state = AsyncValue.data(post);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}
