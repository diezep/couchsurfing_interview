import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(centerTitle: false, title: Text('Feed'));
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
