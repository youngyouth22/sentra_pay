import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';
import '../../../../core/network/dio_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/silent_verify_init_model.dart';
import '../models/silent_verify_result_model.dart';
import '../models/device_binding_model.dart';

abstract class AuthRemoteDataSource {
  Future<SilentVerifyInitModel> initSilentVerify(
      String phoneNumber, String redirectUri);
  Future<SilentVerifyResultModel> verifySilentAuth(
      String phoneNumber, String code, String state);
  Future<DeviceBindingModel> bindDevice(String phoneNumber, String? deviceId);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;
  final DeviceInfoPlugin deviceInfoPlugin;

  AuthRemoteDataSourceImpl({
    required this.dioClient,
    required this.deviceInfoPlugin,
  });

  @override
  Future<SilentVerifyInitModel> initSilentVerify(
      String phoneNumber, String redirectUri) async {
    try {
      final response = await dioClient.post(
        '/v1/auth/silent-verify/init',
        data: {
          'phoneNumber': phoneNumber,
          'redirectUri': redirectUri,
        },
      );

      if (response.statusCode == 200) {
        return SilentVerifyInitModel.fromJson(response.data);
      } else {
        throw AuthException(message: 'Failed to init silent verify');
      }
    } catch (e) {
      throw AuthException(message: e.toString());
    }
  }

  @override
  Future<SilentVerifyResultModel> verifySilentAuth(
      String phoneNumber, String code, String state) async {
    try {
      final response = await dioClient.post(
        '/v1/auth/silent-verify/verify',
        data: {
          'phoneNumber': phoneNumber,
          'code': code,
          'state': state,
        },
      );

      if (response.statusCode == 200) {
        return SilentVerifyResultModel.fromJson(response.data);
      } else {
        throw AuthException(message: 'Failed to verify silent auth');
      }
    } catch (e) {
      throw AuthException(message: e.toString());
    }
  }

  @override
  Future<DeviceBindingModel> bindDevice(
      String phoneNumber, String? deviceId) async {
    try {
      String resolvedDeviceId = deviceId ?? await _getDeviceId();

      final response = await dioClient.post(
        '/v1/auth/device-bind',
        data: {
          'deviceId': resolvedDeviceId,
          'phoneNumber': phoneNumber,
        },
      );

      if (response.statusCode == 200) {
        return DeviceBindingModel.fromJson(response.data);
      } else {
        throw AuthException(message: 'Failed to bind device');
      }
    } catch (e) {
      throw AuthException(message: e.toString());
    }
  }

  Future<String> _getDeviceId() async {
    try {
      if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        return iosInfo.identifierForVendor ?? 'unknown_ios_device';
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        return androidInfo.id;
      }
    } catch (_) {}
    return 'unknown_device';
  }
}
