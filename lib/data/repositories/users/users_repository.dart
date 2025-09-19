import 'dart:async';

import 'package:couchsurfing_interview/domain/models/user/user.dart';

abstract class IUsersRepository {
  FutureOr<User> getByUsername(String username);
  FutureOr<User> get(int id);
}
