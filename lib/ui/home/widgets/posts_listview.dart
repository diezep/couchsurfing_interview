import 'package:couchsurfing_interview/configs/assets.dart';
import 'package:couchsurfing_interview/ui/home/notifiers/posts_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostsListview extends ConsumerWidget {
  const PostsListview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postsProvider);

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
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(posts[index].description ?? 'No description'),
          subtitle: Container(
            height: 200,
            child: FadeInImage(
              placeholder: AssetImage(Assets.loadingGif),
              image: NetworkImage(posts[index].photoUrl),
            ),
          ),
        );
      },
    );
  }
}
