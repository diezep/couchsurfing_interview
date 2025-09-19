import 'package:couchsurfing_interview/configs/assets.dart';
import 'package:couchsurfing_interview/domain/models/feed_post/feed_post.dart';
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.feedPost, this.onTap});

  final VoidCallback? onTap;
  final FeedPost feedPost;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: FadeInImage(
              placeholder: AssetImage(Assets.loadingGif),
              image: NetworkImage(feedPost.author.photoURL),
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feedPost.author.username,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Flexible(
                  child: Text(
                    feedPost.post.description ?? 'No description',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      subtitle: Container(
        height: 200,
        margin: EdgeInsets.only(top: 8),
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: Hero(
          tag: feedPost.post.id,
          child: FadeInImage(
            placeholder: AssetImage(Assets.loadingGif),
            image: NetworkImage(feedPost.post.photoUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
