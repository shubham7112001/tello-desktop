
import 'package:window_manager/window_manager.dart';

class WindowCheckOnTop{
  static Future<bool> isWindowOnTop() async {
    return await windowManager.isVisible() && await windowManager.isFocused();
  }
}
