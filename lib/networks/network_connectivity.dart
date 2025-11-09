import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkConnections{
  static Future<bool> checkInternetConnectivity()async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if(connectivityResult == ConnectivityResult.wifi || connectivityResult == ConnectivityResult.mobile || connectivityResult == ConnectivityResult.ethernet) return true;
    return false;
  }
}