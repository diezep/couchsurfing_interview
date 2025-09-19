import 'package:couchsurfing_interview/configs/assets.dart';
import 'package:couchsurfing_interview/domain/models/post/post.dart';
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post, this.onTap});

  final VoidCallback? onTap;
  final Post post;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(post.description ?? 'No description'),
      subtitle: Container(
        height: 200,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: FadeInImage(
          placeholder: AssetImage(Assets.loadingGif),
          image: NetworkImage(post.photoUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
