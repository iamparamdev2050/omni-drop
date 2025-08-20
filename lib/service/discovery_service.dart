import 'package:bonsoir/bonsoir.dart';

class DiscoveryService {
  BonsoirBroadcast? _broadcast;
  BonsoirDiscovery? _discovery;
  final String _serviceType = 'omnidrop-fileshare._tcp';

  // Start broadcasting the device on the local network (e.g: I am available for file sharing)
  Future<void> startBroadcasting(String deviceName) async {
    final service = BonsoirService(
      name: deviceName,
      type: _serviceType,
      port: 8080,
    );
    _broadcast = BonsoirBroadcast(service: service);
    await _broadcast!.start();
  }

  Stream<List<BonsoirService>> discoverDevices(String type) async* {
    _discovery = BonsoirDiscovery(type: type);
    await _discovery!.initialize();

    final List<BonsoirService> discoveredList = [];

    // We use the resolver from our local _discovery instance
    await for (final event in _discovery!.eventStream!) {
      if (event is BonsoirDiscoveryServiceFoundEvent) {
        // FIX: Use the resolver from the class member
        event.service.resolve(_discovery!.serviceResolver);
      } else if (event is BonsoirDiscoveryServiceResolvedEvent) {
        discoveredList.add(event.service!);
      } else if (event is BonsoirDiscoveryServiceLostEvent) {
        discoveredList.removeWhere((s) => s.name == event.service?.name);
      }
      yield List.unmodifiable(discoveredList);
    }
    await _discovery!.start();
  }
}
