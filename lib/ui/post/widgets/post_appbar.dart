import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:flutter/material.dart';

class PostAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PostAppBar({super.key, required this.post});
  final Post post;
  @override
  Widget build(BuildContext context) {
    return AppBar(centerTitle: false, title: Text('${post.id}'));
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
