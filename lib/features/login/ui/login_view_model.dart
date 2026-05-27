import 'dart:async';

import '../../../shared/utils/base_view_model.dart';

class LoginViewModel extends BaseViewModel {
  String _phone = '';
  String _code = '';
  int _countdown = 0;
  Timer? _timer;

  String get phone => _phone;
  String get code => _code;
  int get countdown => _countdown;
  bool get canSendCode => _phone.length == 11 && _countdown == 0;
  bool get canLogin => _phone.length == 11 && _code.length >= 4;

  void setPhone(String value) {
    _phone = value;
    notifyListeners();
  }

  void setCode(String value) {
    _code = value;
    notifyListeners();
  }

  void sendCode() {
    if (!canSendCode) return;
    _countdown = 60;
    notifyListeners();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _countdown--;
      if (_countdown <= 0) {
        timer.cancel();
      }
      notifyListeners();
    });
  }

  bool login() {
    // TODO: real verification
    return true;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
