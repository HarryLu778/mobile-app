import 'package:winclub/screen/di/module/store_module.dart';

mixin screenLayerInjection {
  static Future<void> configurescreenLayerInjection() async {
    await StoreModule.configureStoreModuleInjection();
  }
}
