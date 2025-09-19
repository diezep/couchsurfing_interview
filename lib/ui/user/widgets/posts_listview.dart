import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:flutter/material.dart';

class PostsListView extends StatelessWidget {
  const PostsListView({super.key, required this.posts});
  final List<Post> posts;
  @override
  Widget build(BuildContext context) {
    // WIP
    return ListView.builder(itemBuilder: (c, i) => ListTile());
  }
}
