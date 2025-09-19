import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:couchsurfing_interview/domain/models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'feed_post.freezed.dart';

@freezed
abstract class FeedPost with _$FeedPost {
  const factory FeedPost({required Post post, required User author}) =
      _FeedPost;
}
