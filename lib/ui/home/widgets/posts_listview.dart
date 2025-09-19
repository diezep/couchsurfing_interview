import 'package:couchsurfing_interview/routing/routes.dart';
import 'package:couchsurfing_interview/ui/home/notifiers/posts_notifier.dart';
import 'package:couchsurfing_interview/ui/home/widgets/post_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PostsListview extends ConsumerWidget {
  const PostsListview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(feedPostsProvider);

    if (state.isLoading) {
      return Center(child: CircularProgressIndicator.adaptive());
    }

    if (state.hasError) {
      return Center(child: Text('An error has ocurred, please retry.'));
    }

    final posts = state.value ?? [];
    if (posts.isEmpty) {
      return Center(child: Text('No posts found.'));
    }

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) => PostCard(
        key: Key(posts[index].post.id.toString()),
        onTap: () {
          GoRouter.of(context).push(Routes.post(posts[index].post.id));
        },
        feedPost: posts[index],
      ),
    );
  }
}
