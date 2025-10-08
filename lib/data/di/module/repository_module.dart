import 'dart:async';

import 'package:winclub/data/repository/setting/setting_repository_impl.dart';
import 'package:winclub/data/repository/user/user_repository_impl.dart';
import 'package:winclub/data/sharedpref/shared_preference_helper.dart';
import 'package:winclub/domain/repository/setting/setting_repository.dart';
import 'package:winclub/domain/repository/user/user_repository.dart';

import '../../../di/service_locator.dart';

mixin RepositoryModule {
  static Future<void> configureRepositoryModuleInjection() async {
    // repository:--------------------------------------------------------------
    getIt.registerSingleton<SettingRepository>(SettingRepositoryImpl(
      getIt<SharedPreferenceHelper>(),
    ));

    getIt.registerSingleton<UserRepository>(UserRepositoryImpl(
      getIt<SharedPreferenceHelper>(),
    ));
  }
}
