import 'package:winclub/data/di/data_layer_injection.dart';
import 'package:winclub/domain/di/domain_layer_injection.dart';
import 'package:get_it/get_it.dart';
import 'package:winclub/screen/di/presentation_layer_injection.dart';

final getIt = GetIt.instance;

mixin ServiceLocator {
  static Future<void> configureDependencies() async {
    await DataLayerInjection.configureDataLayerInjection();
    await DomainLayerInjection.configureDomainLayerInjection();
    await screenLayerInjection.configurescreenLayerInjection();
  }
}
