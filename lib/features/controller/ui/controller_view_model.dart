import '../../../shared/utils/base_view_model.dart';

enum MoveDirection { up, down, left, right }

enum ActionButton { eStop, horn, light, photo }

/// Pure-UI controller state: tracks the active joystick direction and the
/// briefly-flashing action button so the view can animate.
///
/// No backend wiring yet — the real robot control (continuous rocker stream
/// plus real RPCs for the action buttons) is a separate task and depends on
/// the new WebSocket transport landing.
/// Until then the screen drives only its own visuals.
class ControllerViewModel extends BaseViewModel {
  MoveDirection? _activeDir;
  ActionButton? _flashing;

  MoveDirection? get activeDir => _activeDir;
  ActionButton? get flashing => _flashing;

  /// No robot is wired up yet, so the screen is always in simulated mode.
  bool get isSimulated => true;

  void onStickMove(MoveDirection? bucket) {
    if (_activeDir == bucket) return;
    _activeDir = bucket;
    notifyListeners();
  }

  void onStickRelease() {
    if (_activeDir == null) return;
    _activeDir = null;
    notifyListeners();
  }

  void tapAction(ActionButton b) {
    _flashing = b;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 180), () {
      if (_flashing == b) {
        _flashing = null;
        notifyListeners();
      }
    });
  }
}
