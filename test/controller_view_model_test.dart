import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/data/repositories/robot_repository.dart';
import 'package:my_app/data/services/rpc_result.dart';
import 'package:my_app/features/controller/ui/controller_view_model.dart';
import 'package:my_app/generated/robot.pb.dart';

class _FakeRepo implements RobotRepository {
  final List<({CommandType type, List<double> params})> sent = [];

  @override
  Future<RpcResult<CommandResponse>> sendCommand({
    required CommandType type,
    List<double> parameters = const [],
  }) async {
    sent.add((type: type, params: List.of(parameters)));
    return RpcSuccess(CommandResponse(accepted: true));
  }

  @override
  noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  group('ControllerViewModel', () {
    test('stick into right bucket sends TURN_RIGHT', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.right);
      expect(repo.sent.single.type, CommandType.TURN_RIGHT);
      expect(vm.activeDir, MoveDirection.right);
    });

    test('same bucket twice sends only once', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.up);
      vm.onStickMove(MoveDirection.up);
      expect(repo.sent.length, 1);
      expect(repo.sent.single.type, CommandType.MOVE_FORWARD);
    });

    test('null bucket after a move sends STOP once', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.left);
      vm.onStickMove(null);
      expect(repo.sent.map((e) => e.type),
          [CommandType.TURN_LEFT, CommandType.STOP]);
      expect(vm.activeDir, isNull);
    });

    test('null bucket while idle sends nothing', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(null);
      expect(repo.sent, isEmpty);
    });

    test('onStickRelease sends STOP', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.down);
      vm.onStickRelease();
      expect(repo.sent.last.type, CommandType.STOP);
      expect(vm.activeDir, isNull);
    });

    test('tapAction(eStop) sends STOP, not CUSTOM_ACTION', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.tapAction(ActionButton.eStop);
      expect(repo.sent.single.type, CommandType.STOP);
      expect(repo.sent.single.params, isEmpty);
    });

    test('tapAction(horn/light/photo) sends CUSTOM_ACTION with correct index', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.tapAction(ActionButton.horn);
      vm.tapAction(ActionButton.light);
      vm.tapAction(ActionButton.photo);
      expect(repo.sent.map((e) => e.type),
          List.filled(3, CommandType.CUSTOM_ACTION));
      expect(repo.sent.map((e) => e.params.single).toList(),
          [0.0, 1.0, 2.0]);
    });

    test('null repository tolerates all calls', () {
      final vm = ControllerViewModel();
      vm.onStickMove(MoveDirection.up);
      vm.onStickMove(null);
      vm.onStickRelease();
      vm.tapAction(ActionButton.eStop);
      vm.tapAction(ActionButton.horn);
      expect(vm.isSimulated, isTrue);
    });
  });
}
