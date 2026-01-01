import 'package:vibration/vibration.dart';

class DetectiveUtils {
  static Future<void> ejecutarAlertaExtrema() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(
        pattern: [0, 500, 200, 500],
        intensities: [0, 255, 0, 255],
      );
    }
  }
}
