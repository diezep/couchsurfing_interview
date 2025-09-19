import 'package:couchsurfing_interview/ui/user/notifiers/user_notifier.dart';
import 'package:couchsurfing_interview/ui/user/widgets/posts_listview.dart';
import 'package:couchsurfing_interview/ui/user/widgets/user_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostScreen extends ConsumerWidget {
  const PostScreen({super.key, required this.username});
  final String username;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userProfileProvider(username));

    if (state.isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator.adaptive()),
      );
    }

    if (state.hasError) {
      return Scaffold(
        body: Center(child: Text('An error has ocurred, please retry.')),
      );
    }

    final user = state.value;
    if (user == null) {
      return Scaffold(body: Center(child: Text('No post found.')));
    }

    return Scaffold(
      appBar: UserAppBar(user: user.user),
      body: PostsListView(posts: user.posts),
    );
  }
}
