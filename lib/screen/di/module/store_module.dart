import 'dart:async';

import 'package:winclub/core/stores/error/error_store.dart';
import 'package:winclub/core/stores/form/form_store.dart';
import 'package:winclub/domain/repository/setting/setting_repository.dart';
import 'package:winclub/domain/usecase/user/is_logged_in_usecase.dart';
import 'package:winclub/domain/usecase/user/login_usecase.dart';
import 'package:winclub/domain/usecase/user/save_login_in_status_usecase.dart';
import 'package:winclub/screen/home/store/language/language_store.dart';
import 'package:winclub/screen/home/store/theme/theme_store.dart';
import 'package:winclub/screen/login/store/login_store.dart';

import '../../../di/service_locator.dart';

mixin StoreModule {
  static Future<void> configureStoreModuleInjection() async {
    // factories:---------------------------------------------------------------
    getIt.registerFactory(() => ErrorStore());
    getIt.registerFactory(() => FormErrorStore());
    getIt.registerFactory(
      () => FormStore(getIt<FormErrorStore>(), getIt<ErrorStore>()),
    );

    getIt.registerSingleton<UserStore>(
      UserStore(getIt<IsLoggedInUseCase>(), getIt<SaveLoginStatusUseCase>(),
          getIt<LoginUseCase>(), getIt<FormErrorStore>(), getIt<ErrorStore>()),
    );

    getIt.registerSingleton<ThemeStore>(
      ThemeStore(
        getIt<SettingRepository>(),
        getIt<ErrorStore>(),
      ),
    );

    getIt.registerSingleton<LanguageStore>(
      LanguageStore(
        getIt<SettingRepository>(),
        getIt<ErrorStore>(),
      ),
    );
  }
}
