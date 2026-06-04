import '../../../shared/utils/base_view_model.dart';

enum WifiSetupState { input, sending, success, failed }

/// Wi-Fi provisioning happens over BLE during the bluetooth → wifi-setup flow,
/// not over gRPC. The BLE write isn't wired yet, so [submit] simulates a
/// successful provision; swap the delay for the real BLE characteristic write
/// when the bluetooth layer lands.
class WifiSetupViewModel extends BaseViewModel {
  String _ssid = '';
  String _password = '';
  WifiSetupState _state = WifiSetupState.input;
  String? _errorMessage;

  String get ssid => _ssid;
  String get password => _password;
  WifiSetupState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get canSubmit =>
      _ssid.isNotEmpty && _password.isNotEmpty && _state == WifiSetupState.input;

  void setSsid(String value) {
    _ssid = value;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  Future<void> submit() async {
    _state = WifiSetupState.sending;
    _errorMessage = null;
    notifyListeners();

    // TODO(ble): write SSID/password to the robot over BLE. Simulated for now.
    await Future.delayed(const Duration(seconds: 2));
    _state = WifiSetupState.success;
    notifyListeners();
  }

  void retry() {
    _state = WifiSetupState.input;
    _errorMessage = null;
    notifyListeners();
  }
}
