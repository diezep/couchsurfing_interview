import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:couchsurfing_interview/domain/models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_user.freezed.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({required List<Post> posts, required User user}) =
      _UserProfile;
}
