import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/features/controller/ui/controller_view_model.dart';
import 'package:my_app/features/controller/ui/widgets/joystick_pad.dart';

void main() {
  group('bucketFromStick', () {
    test('center is null', () => expect(bucketFromStick(0, 0), isNull));
    test('inside dead zone is null',
        () => expect(bucketFromStick(0.2, 0.0), isNull));
    test('right', () => expect(bucketFromStick(0.9, 0.0), MoveDirection.right));
    test('left', () => expect(bucketFromStick(-0.9, 0.0), MoveDirection.left));
    test('up (negative y)',
        () => expect(bucketFromStick(0.0, -0.9), MoveDirection.up));
    test('down (positive y)',
        () => expect(bucketFromStick(0.0, 0.9), MoveDirection.down));
    test('diagonal favors larger axis',
        () => expect(bucketFromStick(0.7, 0.5), MoveDirection.right));
  });
}
