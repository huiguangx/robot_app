import '../../../data/repositories/robot_repository.dart';
import '../../../data/services/rpc_result.dart';
import '../../../shared/utils/base_view_model.dart';

enum WifiSetupState { input, sending, success, failed }

class WifiSetupViewModel extends BaseViewModel {
  final RobotRepository? _repository;

  String _ssid = '';
  String _password = '';
  WifiSetupState _state = WifiSetupState.input;
  String? _errorMessage;

  WifiSetupViewModel({RobotRepository? repository}) : _repository = repository; // ignore: prefer_initializing_formals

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

    if (_repository != null) {
      final result = await _repository.configureWifi(
        ssid: _ssid,
        password: _password,
      );
      switch (result) {
        case RpcSuccess():
          _state = WifiSetupState.success;
        case RpcFailure(:final message):
          _state = WifiSetupState.failed;
          _errorMessage = message;
      }
    } else {
      // Simulated: no server available
      await Future.delayed(const Duration(seconds: 2));
      _state = WifiSetupState.success;
    }
    notifyListeners();
  }

  void retry() {
    _state = WifiSetupState.input;
    _errorMessage = null;
    notifyListeners();
  }
}
