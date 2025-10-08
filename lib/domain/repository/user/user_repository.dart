import 'dart:async';

import 'package:winclub/domain/usecase/user/login_usecase.dart';

import '../../entity/user/user.dart';

abstract class UserRepository {
  Future<User?> login(LoginParams params);

  Future<void> saveIsLoggedIn(String value);

  Future<String?> get authToken;
}
