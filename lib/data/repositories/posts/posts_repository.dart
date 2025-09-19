import 'dart:async';

import 'package:couchsurfing_interview/domain/models/post/post.dart';

abstract class IPostsRepository {
  FutureOr<List<Post>> lists();
  FutureOr<Post> getById(int id);
}
