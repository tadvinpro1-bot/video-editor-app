import 'package:permission_handler/permission_handler.dart';

class AppPermissions {
  static Future<void> requestCore() async {
    await [
      Permission.camera,
      Permission.microphone,
      Permission.photos,
      Permission.storage,
      Permission.locationWhenInUse,
    ].request();
  }
}
