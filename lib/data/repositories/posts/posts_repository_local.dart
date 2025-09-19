import 'dart:async';

import 'package:couchsurfing_interview/configs/assets.dart';
import 'package:couchsurfing_interview/data/repositories/posts/posts_repository.dart';
import 'package:couchsurfing_interview/data/services/local_storage_service.dart';
import 'package:couchsurfing_interview/domain/models/post/post.dart';

class PostsRepositoryLocal
    with LocalStorageService<Post>
    implements IPostsRepository {
  @override
  FutureOr<List<Post>> lists() async {
    await Future.delayed(Duration(milliseconds: 200));

    return storage;
  }

  @override
  JsonConverterFunction<Post> get fromMapConverter => Post.fromJson;

  @override
  String get path => Assets.posts;

  @override
  FutureOr<Post> get(int id) async {
    await Future.delayed(Duration(milliseconds: 200));
    int index = storage.indexWhere((post) => post.id == id);
    return storage[index];
  }

  @override
  FutureOr<List<Post>> byAuthorId(int id) async {
    await Future.delayed(Duration(milliseconds: 200));
    return storage.where((post) => post.authorId == id).toList();
  }
}
