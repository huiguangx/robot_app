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

    test('onDpadDown sets dpadDir and onDpadUp clears it', () {
      final vm = ControllerViewModel();
      vm.onDpadDown(MoveDirection.right);
      expect(vm.dpadDir, MoveDirection.right);
      vm.onDpadUp();
      expect(vm.dpadDir, isNull);
    });

    test('selectTab switches capture tab', () {
      final vm = ControllerViewModel();
      var notifications = 0;
      vm.addListener(() => notifications++);
      expect(vm.captureTab, CaptureTab.video);
      vm.selectTab(CaptureTab.audio);
      expect(vm.captureTab, CaptureTab.audio);
      vm.selectTab(CaptureTab.audio); // no-op
      expect(notifications, 1);
    });

    test('selectMode switches between remote and guard', () {
      final vm = ControllerViewModel();
      expect(vm.mode, ControlMode.remote);
      vm.selectMode(ControlMode.guard);
      expect(vm.mode, ControlMode.guard);
    });

    test('toggleCamera / toggleMic flip booleans', () {
      final vm = ControllerViewModel();
      expect(vm.cameraOn, isTrue);
      vm.toggleCamera();
      expect(vm.cameraOn, isFalse);
      expect(vm.micOn, isTrue);
      vm.toggleMic();
      expect(vm.micOn, isFalse);
    });

    test('togglePosture toggles and clears', () {
      final vm = ControllerViewModel();
      expect(vm.posture, isNull);
      vm.togglePosture(Posture.stand);
      expect(vm.posture, Posture.stand);
      vm.togglePosture(Posture.crouch);
      expect(vm.posture, Posture.crouch);
      vm.togglePosture(Posture.crouch); // re-tap clears
      expect(vm.posture, isNull);
    });

    test('toggleVideo / toggleActionLibrary flip booleans', () {
      final vm = ControllerViewModel();
      expect(vm.videoOpen, isTrue);
      vm.toggleVideo();
      expect(vm.videoOpen, isFalse);
      expect(vm.actionLibraryOpen, isFalse);
      vm.toggleActionLibrary();
      expect(vm.actionLibraryOpen, isTrue);
    });

    test('triggerEStop arms briefly then clears', () async {
      final vm = ControllerViewModel();
      vm.triggerEStop();
      expect(vm.eStopArmed, isTrue);
      await Future.delayed(const Duration(milliseconds: 220));
      expect(vm.eStopArmed, isFalse);
    });

    test('is always simulated until the robot is wired up', () {
      expect(ControllerViewModel().isSimulated, isTrue);
    });
  });
}
