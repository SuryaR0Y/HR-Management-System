import 'dart:async';
import 'dart:ui';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:hrmware/core/location/location_service.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/token_manager/token_manager.dart';

@pragma('vm:entry-point')
void locationServiceEntryPoint(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  final TokenManager tokenManager = TokenManager();
  final dioClient = DioClient(tokenManager);

  Timer? timer;

  if (service is AndroidServiceInstance) {
    service.setAsForegroundService();
  }

  ///  Immediate one-time location hit
  service.on('sendOnce').listen((_) async {
    final location = await LocationService.getCurrentLocation();

    if (location != null) {
      try {
        await dioClient.dio.post(AppEndpoints.location, data: {'latitude': location['lat'], 'longitude': location['long'], 'device': 'mobile_app'});
      } catch (_) {}
    }
  });

  /// Periodic tracking (every 6 minutes)
  service.on('startTracking').listen((_) {
    timer?.cancel();

    timer = Timer.periodic(const Duration(minutes: 6), (_) async {
      final location = await LocationService.getCurrentLocation();

      if (location != null) {
        try {
          await dioClient.dio.post(AppEndpoints.location, data: {'latitude': location['lat'], 'longitude': location['long'], 'device': 'mobile_app'});
        } catch (_) {}
      }
    });
  });

  /// Send location once AND stop service safely
  service.on('sendOnceAndStop').listen((_) async {
    final location = await LocationService.getCurrentLocation();

    if (location != null) {
      try {
        await dioClient.dio.post(AppEndpoints.location, data: {'latitude': location['lat'], 'longitude': location['long'], 'device': 'mobile_app'});
      } catch (_) {}
    }

    timer?.cancel();
    service.stopSelf();
  });

  service.on('stopTracking').listen((_) {
    timer?.cancel();
    timer = null;
  });

  service.on('stopService').listen((_) {
    timer?.cancel();
    service.stopSelf();
  });
}
