import 'package:couchsurfing_interview/ui/home/widgets/home_appbar.dart';
import 'package:couchsurfing_interview/ui/home/widgets/posts_listview.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: HomeAppBar(), body: PostsListview());
  }
}
