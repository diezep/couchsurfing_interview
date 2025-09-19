import 'package:couchsurfing_interview/ui/post/notifiers/post_notifier.dart';
import 'package:couchsurfing_interview/ui/post/widgets/post_appbar.dart';
import 'package:couchsurfing_interview/ui/post/widgets/post_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostScreen extends ConsumerWidget {
  const PostScreen({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postProvider(id));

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

    final post = state.value;
    if (post == null) {
      return Scaffold(body: Center(child: Text('No post found.')));
    }

    return Scaffold(
      appBar: PostAppBar(post: post),
      body: PostDetails(post: post),
    );
  }
}
