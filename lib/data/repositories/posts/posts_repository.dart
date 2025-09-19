import 'dart:async';

import 'package:couchsurfing_interview/domain/models/post/post.dart';

abstract class IPostsRepository {
  FutureOr<List<Post>> lists();
  FutureOr<Post> get(int id);
  FutureOr<List<Post>> byAuthorId(int id);
}
