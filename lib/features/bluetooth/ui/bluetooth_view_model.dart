import '../../../shared/utils/base_view_model.dart';

enum BluetoothState {
  scanning,
  found,
  pairing,
  paired,
  poweringOn,
  poweredOn,
}

class BluetoothViewModel extends BaseViewModel {
  BluetoothState _state = BluetoothState.scanning;
  BluetoothState get state => _state;

  BluetoothViewModel() {
    _simulateScan();
  }

  Future<void> _simulateScan() async {
    await Future.delayed(const Duration(seconds: 2));
    _state = BluetoothState.found;
    notifyListeners();
  }

  Future<void> pair() async {
    _state = BluetoothState.pairing;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _state = BluetoothState.paired;
    notifyListeners();
  }

  Future<void> powerOn() async {
    _state = BluetoothState.poweringOn;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _state = BluetoothState.poweredOn;
    notifyListeners();
  }
}
