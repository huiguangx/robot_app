import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/features/controller/ui/controller_view_model.dart';

void main() {
  group('ControllerViewModel', () {
    test('onStickMove updates activeDir', () {
      final vm = ControllerViewModel();
      vm.onStickMove(MoveDirection.right);
      expect(vm.activeDir, MoveDirection.right);
    });

    test('same bucket twice keeps a single active direction', () {
      final vm = ControllerViewModel();
      var notifications = 0;
      vm.addListener(() => notifications++);
      vm.onStickMove(MoveDirection.up);
      vm.onStickMove(MoveDirection.up);
      expect(vm.activeDir, MoveDirection.up);
      expect(notifications, 1); // second identical move is a no-op
    });

    test('null bucket after a move clears activeDir', () {
      final vm = ControllerViewModel();
      vm.onStickMove(MoveDirection.left);
      vm.onStickMove(null);
      expect(vm.activeDir, isNull);
    });

    test('null bucket while idle notifies nothing', () {
      final vm = ControllerViewModel();
      var notifications = 0;
      vm.addListener(() => notifications++);
      vm.onStickMove(null);
      expect(notifications, 0);
    });

    test('onStickRelease clears activeDir', () {
      final vm = ControllerViewModel();
      vm.onStickMove(MoveDirection.down);
      vm.onStickRelease();
      expect(vm.activeDir, isNull);
    });

    test('onStickRelease while idle is a no-op', () {
      final vm = ControllerViewModel();
      var notifications = 0;
      vm.addListener(() => notifications++);
      vm.onStickRelease();
      expect(notifications, 0);
    });

    test('tapAction sets the flashing button', () {
      final vm = ControllerViewModel();
      vm.tapAction(ActionButton.horn);
      expect(vm.flashing, ActionButton.horn);
    });

    test('flashing clears after the animation delay', () async {
      final vm = ControllerViewModel();
      vm.tapAction(ActionButton.light);
      expect(vm.flashing, ActionButton.light);
      await Future.delayed(const Duration(milliseconds: 220));
      expect(vm.flashing, isNull);
    });

    test('is always simulated until the robot is wired up', () {
      expect(ControllerViewModel().isSimulated, isTrue);
    });
  });
}
