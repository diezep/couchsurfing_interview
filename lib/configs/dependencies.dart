import 'package:couchsurfing_interview/data/repositories/posts/posts_repository_local.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final postsRepository = Provider((_) => PostsRepositoryLocal()..setup());
