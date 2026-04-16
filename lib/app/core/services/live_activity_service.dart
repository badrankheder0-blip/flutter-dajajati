import 'dart:async';
import 'dart:developer';
import 'package:flutter/services.dart';

class LiveActivityModel {
  final String carModel;
  final String driverCode;
  final int minutesToArrive;
  final int carArriveProgress;

  LiveActivityModel({
    required this.carModel,
    required this.driverCode,
    required this.minutesToArrive,
    required this.carArriveProgress,
  });

  Map<String, dynamic> toJson() => {
    'carModel': carModel,
    'driverCode': driverCode,
    'minutesToArrive': minutesToArrive,
    'carArriveProgress': carArriveProgress,
  };

  @override
  String toString() =>
      'LiveActivityModel(carModel: $carModel, driverCode: $driverCode, minutesToArrive: $minutesToArrive, carArriveProgress: $carArriveProgress)';
}

class LiveActivityService {
  static const _platform = MethodChannel('liveActivityChannel');

  // Singleton
  static final LiveActivityService _instance = LiveActivityService._internal();

  factory LiveActivityService() => _instance;

  LiveActivityService._internal();

  Future<bool> startLiveActivity({required LiveActivityModel data}) async {
    try {
      final result = await _platform.invokeMethod(
        'startLiveActivity',
        data.toJson(),
      );
      return result == true;
    } on PlatformException catch (e) {
      log("Failed to start live activity: '${e.message}'.");
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateLiveActivity({required LiveActivityModel data}) async {
    try {
      final result = await _platform.invokeMethod(
        'updateLiveActivity',
        data.toJson(),
      );
      return result == true;
    } on PlatformException catch (e) {
      log("Failed to update live activity: '${e.message}'.");
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> endLiveActivity() async {
    try {
      final result = await _platform.invokeMethod('endLiveActivity');
      return result == true;
    } on PlatformException catch (e) {
      log("Failed to end live activity: '${e.message}'.");
      return false;
    } catch (e) {
      return false;
    }
  }
}
