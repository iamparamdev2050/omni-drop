import 'package:get_it/get_it.dart';
import 'package:psapp/service/discovery_service.dart';
import 'package:psapp/service/socket_service.dart';

final getIt = GetIt.instance;

void setupDI() {
  // Register services and dependencies here

  getIt.registerLazySingleton(() => DiscoveryService());
  getIt.registerLazySingleton(() => SocketService());
}
