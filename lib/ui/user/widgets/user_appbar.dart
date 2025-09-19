import 'package:couchsurfing_interview/domain/models/user/user.dart';
import 'package:flutter/material.dart';

class UserAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UserAppBar({super.key, required this.user});
  final User user;
  @override
  Widget build(BuildContext context) {
    return AppBar(centerTitle: false, title: Text('@${user.username}'));
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
