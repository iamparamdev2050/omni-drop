import 'dart:async';

import 'package:bonsoir/bonsoir.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:psapp/core/di.dart';
import 'package:psapp/service/discovery_service.dart';

enum DiscoveryStateType { initial, active }

class DiscoveryState {
  final bool isScanning;
  final bool isBroadcasting;
  final List<BonsoirService> discoveredDevices;
  final DiscoveryStateType type;

  DiscoveryState({
    required this.isScanning,
    required this.isBroadcasting,
    required this.discoveredDevices,
    required this.type,
  });

  DiscoveryState copyWith({
    bool? isScanning,
    bool? isBroadcasting,
    List<BonsoirService>? discoveredDevices,
    DiscoveryStateType? type,
  }) {
    return DiscoveryState(
      isScanning: isScanning ?? this.isScanning,
      isBroadcasting: isBroadcasting ?? this.isBroadcasting,
      discoveredDevices: discoveredDevices ?? this.discoveredDevices,
      type: type ?? this.type,
    );
  }
}

class DiscoveryNotifier extends AsyncNotifier<DiscoveryState> {
  @override
  FutureOr<DiscoveryState> build() async {
    // 1. Get the service from its provider
    final service = ref.watch(discoveryServiceProvider);

    // 2. Listen to the stream.
    // We use '_fluxa-share._tcp' as our app's unique identifier.
    service
        .discoverDevices('omnidrop-fileshare._tcp')
        .listen(
          (devices) {
            // 3. Update the state manually when new devices arrive
            state = AsyncData(
              DiscoveryState(
                isScanning: true,
                isBroadcasting: state.value?.isBroadcasting ?? false,
                discoveredDevices: devices,
                type: DiscoveryStateType.active,
              ),
            );
          },
          onError: (err, stack) {
            state = AsyncError(err, stack);
          },
        );

    // Initial state before any devices are found
    return DiscoveryState(
      isScanning: false,
      isBroadcasting: false,
      discoveredDevices: [],
      type: DiscoveryStateType.initial,
    );
  }
}

final discoveryServiceProvider = Provider<DiscoveryService>(
  (ref) => getIt<DiscoveryService>(),
);

final discoveryNotifierProvider =
    AsyncNotifierProvider<DiscoveryNotifier, DiscoveryState>(
      DiscoveryNotifier.new,
    );
