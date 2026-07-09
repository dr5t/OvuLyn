import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'secure_storage_service.dart';

class DeviceFingerprintService {
  static final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();

  static Future<String> getDeviceFingerprint() async {
    // Check if we already have one
    String? existingId = await SecureStorageService.getDeviceId();
    if (existingId != null && existingId.isNotEmpty) {
      return existingId;
    }

    // Generate new one
    String newId = '';
    
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo build = await _deviceInfoPlugin.androidInfo;
        newId = '${build.brand}_${build.model}_${build.id}';
      } else if (Platform.isIOS) {
        IosDeviceInfo data = await _deviceInfoPlugin.iosInfo;
        newId = '${data.name}_${data.systemVersion}_${data.identifierForVendor}';
      } else {
        newId = 'unknown_device_${DateTime.now().millisecondsSinceEpoch}';
      }
      
      // Clean up the string to be a valid header value
      newId = newId.replaceAll(RegExp(r'[^a-zA-Z0-9_\-\.]'), '_');
      
      await SecureStorageService.saveDeviceId(newId);
    } catch (e) {
      newId = 'fallback_${DateTime.now().millisecondsSinceEpoch}';
    }

    return newId;
  }
}
