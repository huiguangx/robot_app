import '../../../data/repositories/robot_repository.dart';
import '../../../generated/robot.pbenum.dart';
import '../../../shared/utils/base_view_model.dart';

enum MoveDirection { up, down, left, right }

enum ActionButton { eStop, horn, light, photo }

enum ControllerLayout { landscape, portrait }

class ControllerViewModel extends BaseViewModel {
  final RobotRepository? _repository;

  ControllerLayout _layout = ControllerLayout.landscape;
  MoveDirection? _activeDir;
  ActionButton? _flashing;

  ControllerViewModel({RobotRepository? repository})
      : _repository = repository; // ignore: prefer_initializing_formals

  ControllerLayout get layout => _layout;
  MoveDirection? get activeDir => _activeDir;
  ActionButton? get flashing => _flashing;
  bool get isSimulated => _repository == null;

  void toggleLayout() {
    _layout = _layout == ControllerLayout.landscape
        ? ControllerLayout.portrait
        : ControllerLayout.landscape;
    notifyListeners();
  }

  void onStickMove(MoveDirection? bucket) {
    if (_activeDir == bucket) return;
    _activeDir = bucket;
    notifyListeners();
    if (bucket == null) {
      _repository?.sendCommand(type: CommandType.STOP);
    } else {
      _repository?.sendCommand(type: _dirToCommand(bucket));
    }
  }

  void onStickRelease() {
    if (_activeDir == null) return;
    _activeDir = null;
    notifyListeners();
    _repository?.sendCommand(type: CommandType.STOP);
  }

  void tapAction(ActionButton b) {
    _flashing = b;
    notifyListeners();
    if (b == ActionButton.eStop) {
      _repository?.sendCommand(type: CommandType.STOP);
    } else {
      _repository?.sendCommand(
        type: CommandType.CUSTOM_ACTION,
        parameters: [_actionIndex(b).toDouble()],
      );
    }
    Future.delayed(const Duration(milliseconds: 180), () {
      if (_flashing == b) {
        _flashing = null;
        notifyListeners();
      }
    });
  }

  CommandType _dirToCommand(MoveDirection dir) => switch (dir) {
        MoveDirection.up => CommandType.MOVE_FORWARD,
        MoveDirection.down => CommandType.MOVE_BACKWARD,
        MoveDirection.left => CommandType.TURN_LEFT,
        MoveDirection.right => CommandType.TURN_RIGHT,
      };

  int _actionIndex(ActionButton b) => switch (b) {
        ActionButton.eStop => -1, // unused (eStop handled above)
        ActionButton.horn => 0,
        ActionButton.light => 1,
        ActionButton.photo => 2,
      };
}
