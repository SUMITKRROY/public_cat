import 'package:get_it/get_it.dart';
import '../auth_service.dart';

import '../storage_service.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  final storage = StorageService();
  await storage.init();
  locator.registerSingleton<StorageService>(storage);
  locator.registerLazySingleton<AuthService>(() => AuthService(storage: locator()));
}
