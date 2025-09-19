import 'dart:async';

import 'package:couchsurfing_interview/configs/assets.dart';
import 'package:couchsurfing_interview/data/repositories/users/users_repository.dart';
import 'package:couchsurfing_interview/data/services/local_storage_service.dart';
import 'package:couchsurfing_interview/domain/models/user/user.dart';

class UsersRepositoryLocal
    with LocalStorageService<User>
    implements IUsersRepository {
  @override
  FutureOr<User> getByUsername(String username) async {
    await Future.delayed(Duration(milliseconds: 200));
    int index = storage.indexWhere((user) => user.username == username);
    return storage[index];
  }

  @override
  FutureOr<User> get(int id) async {
    await Future.delayed(Duration(milliseconds: 200));
    int index = storage.indexWhere((user) => user.id == id);
    return storage[index];
  }

  @override
  JsonConverterFunction<User> get fromMapConverter => User.fromJson;

  @override
  String get path => Assets.users;
}
